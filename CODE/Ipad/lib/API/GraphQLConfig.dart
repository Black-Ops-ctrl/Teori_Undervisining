import 'package:flutter/material.dart';
import 'package:graphql/client.dart';

class GraphQLConfig {
  static HttpLink httpLink = HttpLink(
    'https://tr-appsrvc-elevoprettelse-dev-azwe.azurewebsites.net',
    defaultHeaders: {
      'authorization': 'c62d523d-0976-4f58-9108-6910b9367013',
    },
  );

  static ValueNotifier<GraphQLClient> client = ValueNotifier(
    GraphQLClient(
      link: httpLink,
      cache: GraphQLCache(),
    ),
  );
}
