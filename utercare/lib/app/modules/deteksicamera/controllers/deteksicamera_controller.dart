import 'dart:math';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:utercare/app/data/models/history_model.dart';
import 'package:utercare/app/modules/history/controllers/history_controller.dart';

class DeteksiCameraController extends GetxController {
  late Interpreter interpreter;
  List<String> labels = [];
  CameraController? cameraController;
  List<CameraDescription> cameras = [];
  int selectedCameraIndex = 0;
  var isCameraInitialized = false.obs;
  var history = <HistoryItem>[].obs;
  final HistoryController historyController = Get.find<HistoryController>();

  final poseDetector = PoseDetector(
    options: PoseDetectorOptions(mode: PoseDetectionMode.stream),
  );

  var predictedLabel = 'unknown'.obs;
  bool isDetecting = false;

  @override
  void onInit() {
    super.onInit();
    loadModel();
  }

  @override
  void onClose() {
    cameraController?.stopImageStream();
    cameraController?.dispose();
    interpreter.close();
    poseDetector.close();
    super.onClose();
  }

  Future<void> loadModel() async {
    try {
      interpreter = await Interpreter.fromAsset('assets/models/model.tflite');
      final labelData = await rootBundle.loadString('assets/labels/label.txt');
      labels = labelData.split('\n').where((e) => e.trim().isNotEmpty).toList();
      debugPrint('✅ Model loaded');
      debugPrint('Labels: ${labels.length}');
    } catch (e) {
      debugPrint("❌ Error loading model: $e");
    }
  }

  Future<void> startCamera() async {
    cameras = await availableCameras();
    await initializeCamera(selectedCameraIndex);
  }

  Future<void> stopCamera() async {
    await cameraController?.stopImageStream();
    await cameraController?.dispose();
    cameraController = null;
    isCameraInitialized.value = false;
    predictedLabel.value = 'unknown';
  }

  Future<void> switchCamera() async {
    if (cameras.isEmpty) {
      cameras = await availableCameras();
    }
    selectedCameraIndex = (selectedCameraIndex + 1) % cameras.length;
    await stopCamera();
    await initializeCamera(selectedCameraIndex);
  }

  Future<void> initializeCamera(int cameraIndex) async {
    try {
      final selectedCamera = cameras[cameraIndex];

      cameraController = CameraController(
        selectedCamera,
        ResolutionPreset.medium,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.nv21,
      );

      await cameraController!.initialize();
      await cameraController!.startImageStream(processCameraImage);
      isCameraInitialized.value = true;

      debugPrint('✅ Camera initialized');
    } catch (e) {
      debugPrint('❌ Camera init error: $e');
    }
  }

  void processCameraImage(CameraImage image) async {
    if (isDetecting) return;
    if (cameraController == null ||
        !cameraController!.value.isStreamingImages) {
      debugPrint("❌ Camera is not streaming.");
      return;
    }

    isDetecting = true;

    try {
      final WriteBuffer allBytes = WriteBuffer();
      for (final Plane plane in image.planes) {
        allBytes.putUint8List(plane.bytes);
      }
      final bytes = allBytes.done().buffer.asUint8List();

      final rotation = InputImageRotationValue.fromRawValue(
            cameraController!.description.sensorOrientation,
          ) ??
          InputImageRotation.rotation0deg;

      final format = InputImageFormatValue.fromRawValue(image.format.raw);
      if (format == null) {
        debugPrint("❌ Format tidak didukung: ${image.format.raw}");
        isDetecting = false;
        return;
      }

      final inputImage = InputImage.fromBytes(
        bytes: bytes,
        metadata: InputImageMetadata(
          size: Size(image.width.toDouble(), image.height.toDouble()),
          rotation: rotation,
          format: format,
          bytesPerRow: image.planes[0].bytesPerRow,
        ),
      );

      final poses = await poseDetector.processImage(inputImage);

      if (poses.isNotEmpty) {
        debugPrint('✅ Pose detected!');

        final pose = poses.first;

        final List<double> xCoords = [];
        final List<double> yCoords = [];

        for (var lmType in PoseLandmarkType.values) {
          final lm = pose.landmarks[lmType];
          if (lm != null) {
            xCoords.add(lm.x / cameraController!.value.previewSize!.width);
            yCoords.add(lm.y / cameraController!.value.previewSize!.height);
          } else {
            xCoords.add(0.0);
            yCoords.add(0.0);
          }
        }

        final keypoints = [...xCoords, ...yCoords];

        debugPrint('📌 Extracted keypoints: ${keypoints.length}');

        if (keypoints.length == 66) {
          // Bentuk input menjadi [1, 11, 6, 1]
          final reshapedInput = List.generate(
              1,
              (_) => List.generate(
                  11, (i) => List.generate(6, (j) => [keypoints[i * 6 + j]])));

          final outputTensor = interpreter.getOutputTensor(0);
          final outputShape = outputTensor.shape;
          final output = List.generate(
              outputShape[0], (_) => List.filled(outputShape[1], 0.0));

          interpreter.run(reshapedInput, output);

          final predictions = output[0];
          final maxIndex =
              predictions.indexWhere((e) => e == predictions.reduce(max));

          if (maxIndex >= 0 && maxIndex < labels.length) {
            predictedLabel.value = labels[maxIndex];
            debugPrint("✅ Predicted: ${predictedLabel.value}");

            if (history.isEmpty || history.last.label != predictedLabel.value) {
              history.add(HistoryItem(
                label: predictedLabel.value,
                timestamp: DateTime.now(),
              ));
              historyController
                  .addHistory('Deteksi pose: ${predictedLabel.value}');
            }
          } else {
            debugPrint("⚠️ Prediction index out of bounds");
          }
        } else {
          debugPrint("⚠️ Invalid feature count: ${keypoints.length}");
        }
      } else {
        debugPrint('❌ No pose detected.');
      }
    } catch (e) {
      debugPrint("❌ Pose detection error: $e");
    } finally {
      isDetecting = false;
      await Future.delayed(Duration(milliseconds: 300));
    }
  }
}
