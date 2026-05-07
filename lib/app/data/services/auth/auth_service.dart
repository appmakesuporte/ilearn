import 'dart:io';
import 'package:dio/dio.dart';
import 'package:ilearn/app/core/exceptions/app_exception.dart';
import 'dart:developer';

import 'package:ilearn/app/core/result/result.dart';

class AuthService {
  final Dio backendRestClient;

  AuthService({
    required this.backendRestClient,
  });

  Future<Result<String>> signIn(String email, String password) async {
    try {
      final Response(:data) = await backendRestClient.post(
        '/login',
        data: {
          'email': email,
          'password': password,
        },
      );
      try {
        final token = data['data']['token'] as String;
        if (token.isNotEmpty) {
          return Success(token);
        }
        throw TypeError();
      } catch (e) {
        log('A resposta da API é inválida ou não contém o token.', error: e);
        return Failure(AppException('Erro de comunicação com o servidor.'));
      }
    } on DioException catch (e, s) {
      if (e.response != null) {
        final Response(:statusCode) = e.response!;
        if (statusCode == HttpStatus.forbidden) {
          log('Login ou senha inválidos!', error: e, stackTrace: s);
          return Failure(AppException('Login ou senha inválidos!'));
        }
      }
      log('Erro ao realizar Login', error: e, stackTrace: s);
      return Failure(AppException('Erro ao tentar realizar Login. Verifique sua conexão!'));
    }
  }

  Future<Result<Nil>> signOut() async {
    try {
      final Response() = await backendRestClient.post(
        '/logout',
      );
      return successOfNil();
    } on DioException catch (e, s) {
      log('Erro ao realizar Logout', error: e, stackTrace: s);
      return Failure(AppException('Erro ao realizar Logout.'));
    }
  }

  Future<Result<String>> validateToken() async {
    try {
      final Response(:data) = await backendRestClient.post(
        '/validate-token',
      );
      try {
        final token = data['data']['token'] as String;
        if (token.isNotEmpty) {
          return Success(token);
        }
        throw TypeError();
      } catch (e) {
        log('A resposta da API é inválida ou não contém o token.', error: e);
        return Failure(AppException('Erro de comunicação com o servidor.'));
      }
    } on DioException catch (e, s) {
      if (e.response != null) {
        final Response(:statusCode) = e.response!;
        if (statusCode == HttpStatus.forbidden) {
          log('Usuário não autenticado!', error: e, stackTrace: s);
          return Failure(AppException('Usuário não autenticado!'));
        }
      }
      log('Erro ao validar token', error: e, stackTrace: s);
      return Failure(AppException('Erro ao validar token.'));
    }
  }
}
