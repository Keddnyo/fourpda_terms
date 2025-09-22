import 'package:html/parser.dart' as html_parser;
import 'package:http/http.dart' as http;
import 'package:windows1251/windows1251.dart';

import '../../../../core/constants.dart';

class TermService {
  Future<List<String>> get terms => http
      .get(
        Uri.parse(Constants.termsUrl),
      ) // Make an HTTP GET request to the terms URL
      .then(
        (response) =>
            html_parser
                .parse(response.body) // Parse the HTML response body
                .querySelector(
                  'div.tablepad',
                ) // Select the specific div containing the terms
                ?.innerHtml // Get the inner HTML of the selected div
                .split(
                  RegExp(r'<br\s*/?>'),
                ) // Split the inner HTML by line breaks
                .map(
                  (line) => html_parser.parseFragment(line).text!,
                ) // Parse each line to extract text
                .where((term) => term.isNotEmpty) // Filter out any empty terms
                .map(
                  (term) => windows1251.decode(term.codeUnits),
                ) // Decode terms from Windows-1251 encoding
                .toList() ?? // Convert the iterable to a list, or return an empty list if null
            [],
      );
}
