// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/accept_invitation_request.dart';
import '../models/business_created.dart';
import '../models/create_business_request.dart';
import '../models/create_invitation_request.dart';
import '../models/godowns_request.dart';
import '../models/grants_request.dart';
import '../models/invitation_accepted.dart';
import '../models/invitation_created_response.dart';
import '../models/me_response.dart';
import '../models/otp_request.dart';
import '../models/otp_request_accepted.dart';
import '../models/otp_verify_request.dart';
import '../models/page_response_worker_summary.dart';
import '../models/permissions_response.dart';
import '../models/refresh_request.dart';
import '../models/revoke_request.dart';
import '../models/revoke_response.dart';
import '../models/token_response.dart';
import '../models/update_mobile_request.dart';
import '../models/worker_detail.dart';

part 'm01_identity_access_client.g.dart';

@RestApi()
abstract class M01IdentityAccessClient {
  factory M01IdentityAccessClient(Dio dio, {String? baseUrl}) = _M01IdentityAccessClient;

  /// Sends a sign-in code to the email address.
  ///
  /// Sends a sign-in code to the email address.
  ///  Answers <code>202</code> with the same message whether or not a code was sent; rate limited per email,.
  ///  device and IP (<code>429</code> with <code>Retry-After</code>).
  @POST('/v1/auth/otp/request')
  Future<OtpRequestAccepted> authRequestOtp({
    @Body() required OtpRequest body,
  });

  /// Verifies the emailed code and opens a session, creating the user on first sign-in.
  ///
  /// Verifies the emailed code and opens a session, creating the user on first sign-in.
  ///  Returns an access token and a refresh token; responses are never cached. A new user must add.
  ///  a mobile (<code>PUT /v1/iam/me/mobile</code>) before using any business.
  @POST('/v1/auth/otp/verify')
  Future<TokenResponse> authVerifyOtp({
    @Body() required OtpVerifyRequest body,
  });

  /// Exchanges a refresh token for a new access token and refresh token.
  ///
  /// Exchanges a refresh token for a new access token and refresh token.
  ///  The refresh token rotates: the one sent can no longer be used. Responses are never cached.
  @POST('/v1/auth/token/refresh')
  Future<TokenResponse> authRefresh({
    @Body() required RefreshRequest body,
  });

  /// Creates a business owned by the caller, who must have added a mobile to their profile.
  ///
  /// Creates a business owned by the caller, who must have added a mobile to their profile.
  ///  <code>timezone</code> defaults to <code>Asia/Kolkata</code>. Takes an <code>Idempotency-Key</code>; answers <code>201</code>.
  @POST('/v1/businesses')
  Future<BusinessCreated> businessCreate({
    @Body() required CreateBusinessRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Invites an email to join the business as a worker, emails them the invite link and returns it to.
  ///  the owner too.
  ///
  /// Invites an email to join the business as a worker, emails them the invite link and returns it to.
  ///  the owner too. Owner only; a newer invitation supersedes an open one for the same email, which is.
  ///  how to resend. Takes an <code>Idempotency-Key</code>; answers <code>201</code>, and a replay neither re-sends.
  ///  nor changes anything but returns the same link.
  @POST('/v1/iam/invitations')
  Future<InvitationCreatedResponse> invitationCreate({
    @Body() required CreateInvitationRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Accepts an invitation with its link or token, making the caller a worker of the business.
  ///
  /// Accepts an invitation with its link or token, making the caller a worker of the business. Only the.
  ///  invited email's account can accept, and it must have a mobile on its profile (<code>403.
  ///  PROFILE_INCOMPLETE</code> otherwise). Answers <code>201</code>; used, superseded and expired invitations are.
  ///  rejected. Takes an <code>Idempotency-Key</code>.
  @POST('/v1/iam/invitations/accept')
  Future<InvitationAccepted> invitationAccept({
    @Body() required AcceptInvitationRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns the signed-in user, whether their profile is complete, and the businesses they belong to.
  ///
  /// Returns the signed-in user, whether their profile is complete, and the businesses they belong to.
  @GET('/v1/iam/me')
  Future<MeResponse> accessMe();

  /// Sets or changes the caller's mobile (an Indian mobile number).
  ///
  /// Sets or changes the caller's mobile (an Indian mobile number). Required after sign-up before any.
  ///  business use. It is not verified and other accounts may use the same number. Returns <code>/me</code>.
  @PUT('/v1/iam/me/mobile')
  Future<MeResponse> accessUpdateMobile({
    @Body() required UpdateMobileRequest body,
  });

  /// Returns the caller's role, permissions and godown scope in the selected business.
  ///
  /// Returns the caller's role, permissions and godown scope in the selected business.
  @GET('/v1/iam/permissions')
  Future<PermissionsResponse> accessPermissions();

  /// Lists the workers of the business.
  ///
  /// Lists the workers of the business. Owner only.
  ///
  /// [page] - Zero-based page number.
  ///
  /// [size] - Page size, at most 100.
  @GET('/v1/iam/workers')
  Future<PageResponseWorkerSummary> workerList({
    @Query('page') int? page = 0,
    @Query('size') int? size = 20,
  });

  /// Returns a worker with their permissions and godowns.
  ///
  /// Returns a worker with their permissions and godowns. Owner only.
  @GET('/v1/iam/workers/{id}')
  Future<WorkerDetail> workerGet({
    @Path('id') required String id,
  });

  /// Replaces the godowns the worker may act in with the given set.
  ///
  /// Replaces the godowns the worker may act in with the given set.
  ///  Owner only; requires the worker's current <code>version</code> (<code>409</code> when stale) and an.
  ///  <code>Idempotency-Key</code>.
  @PUT('/v1/iam/workers/{id}/godowns')
  Future<WorkerDetail> workerReplaceGodowns({
    @Path('id') required String id,
    @Body() required GodownsRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Replaces the worker's permissions with the given set.
  ///
  /// Replaces the worker's permissions with the given set.
  ///  Owner only; requires the worker's current <code>version</code> (<code>409</code> when stale) and an.
  ///  <code>Idempotency-Key</code>. Unknown permission codes reject the whole request.
  @PUT('/v1/iam/workers/{id}/permissions')
  Future<WorkerDetail> workerReplacePermissions({
    @Path('id') required String id,
    @Body() required GrantsRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// The body lists the grants the worker returns with; nothing held before suspension is kept implicitly.
  ///
  /// The body lists the grants the worker returns with; nothing held before suspension is kept implicitly.
  @POST('/v1/iam/workers/{id}/reactivate')
  Future<WorkerDetail> workerReactivate({
    @Path('id') required String id,
    @Body() required GrantsRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Suspends the worker, ending their access to the business at once.
  ///
  /// Suspends the worker, ending their access to the business at once. Owner only.
  @POST('/v1/iam/workers/{id}/suspend')
  Future<WorkerDetail> workerSuspend({
    @Path('id') required String id,
  });

  /// Signs out the current session, one named session, or every session of the user.
  ///
  /// Signs out the current session, one named session, or every session of the user.
  ///  Revoked access tokens are rejected immediately; returns the ids of the sessions revoked.
  @POST('/v1/sessions/revoke')
  Future<RevokeResponse> sessionRevoke({
    @Body() required RevokeRequest body,
  });
}
