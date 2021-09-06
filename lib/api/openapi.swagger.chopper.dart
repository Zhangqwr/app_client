//Generated code

part of 'openapi.swagger.dart';

// **************************************************************************
// ChopperGenerator
// **************************************************************************

// ignore_for_file: always_put_control_body_on_new_line, always_specify_types, prefer_const_declarations
class _$Openapi extends Openapi {
  _$Openapi([ChopperClient? client]) {
    if (client == null) return;
    this.client = client;
  }

  @override
  final definitionType = Openapi;

  @override
  Future<Response<PackAccount>> apiLoginPasswdPost(
      {required UserInLogin? body}) {
    final $url = '/api/login/passwd';
    final $body = body;
    final $request = Request('POST', $url, client.baseUrl, body: $body);
    return client.send<PackAccount, PackAccount>($request);
  }

  @override
  Future<Response<Account>> apiLoginPost(
      {required BodyAuthRegisterApiLoginPost? body}) {
    final $url = '/api/login';
    final $body = body;
    final $request = Request('POST', $url, client.baseUrl, body: $body);
    return client.send<Account, Account>($request);
  }

  @override
  Future<Response<PackAccount>> apiLoginDebugGet() {
    final $url = '/api/login/debug';
    final $request = Request('GET', $url, client.baseUrl);
    return client.send<PackAccount, PackAccount>($request);
  }

  @override
  Future<Response<PackAccount>> apiUserXxGet() {
    final $url = '/api/user/xx';
    final $request = Request('GET', $url, client.baseUrl);
    return client.send<PackAccount, PackAccount>($request);
  }

  @override
  Future<Response<ControlVersion>> controlVersionGet() {
    final $url = '/control/version';
    final $request = Request('GET', $url, client.baseUrl);
    return client.send<ControlVersion, ControlVersion>($request);
  }

  @override
  Future<Response<ControlEnviron>> controlEnvironGet() {
    final $url = '/control/environ';
    final $request = Request('GET', $url, client.baseUrl);
    return client.send<ControlEnviron, ControlEnviron>($request);
  }

  @override
  Future<Response<ControlHeartBeat>> controlHeartbeatGet() {
    final $url = '/control/heartbeat';
    final $request = Request('GET', $url, client.baseUrl);
    return client.send<ControlHeartBeat, ControlHeartBeat>($request);
  }

  @override
  Future<Response<ControlHealth>> controlHealthGet() {
    final $url = '/control/health';
    final $request = Request('GET', $url, client.baseUrl);
    return client.send<ControlHealth, ControlHealth>($request);
  }
}
