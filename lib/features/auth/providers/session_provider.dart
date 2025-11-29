import 'dart:convert';

import 'package:delivery/core/models/auth_success_response.dart';
import 'package:delivery/core/providers/cache_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final sessionProvider = Provider<AuthSuccessResponse?>(
  (ref) {
   final session = ref.read(cacheProvider).value?.getString('session');

   if(session == null){
      return null;
   }
   if(session == 'session'){
      return null;
   }
   return AuthSuccessResponse.fromJson(jsonDecode(session));
  },
);
