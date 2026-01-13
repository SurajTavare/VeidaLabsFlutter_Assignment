import 'package:get/get.dart';

class JijiController extends GetxController {
  var query = "Explain RAG".obs;

  var answer = """
Retrieval-Augmented Generation (RAG) combines search with large language models to improve the accuracy of generated answers by providing relevant information from external data sources.
""".obs;
}
