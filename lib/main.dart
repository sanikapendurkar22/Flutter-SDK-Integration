import 'dart:math';
import 'package:flutter/material.dart';
import 'package:hyperkyc_flutter/hyperkyc_config.dart';
import 'package:hyperkyc_flutter/hyperkyc_flutter.dart';
import 'package:hyperkyc_flutter/hyperkyc_result.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  String generateRandomString(int length) {
    const characters =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();

    return String.fromCharCodes(
      Iterable.generate(
        length,
        (_) => characters.codeUnitAt(random.nextInt(characters.length)),
      ),
    );
  }

  void launchAppIdAppKeyHyperKyc(BuildContext context) async {
    final transactionId = generateRandomString(10);

    final hyperKycConfig = HyperKycConfig.fromAppIdAppKey(
      appId: "", // add your appID
      appKey: "", // add your appKey
      workflowId: "", // add your workflowId
      transactionId: "test_123456", // unique string
    );

    //optional
      final Map<String, String> customInputs = {
      'panNumber':'',
       'mobileNumber': ''
      };
     hyperKycConfig.setInputs(inputs: customInputs);

    // Optional
    //hyperKycConfig.setUniqueId(uuid: "test-uuid-123");

    final HyperKycResult result =
        await HyperKyc.launch(hyperKycConfig: hyperKycConfig);

    debugPrint("HyperKycResult: $result");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => launchAppIdAppKeyHyperKyc(context),
          child: const Text('Launch HyperKYC'),
        ),
      ),
    );
  }
}
