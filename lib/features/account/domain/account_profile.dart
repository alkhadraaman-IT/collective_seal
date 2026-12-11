import 'package:equatable/equatable.dart';

class AccountProfile extends Equatable {
  const AccountProfile({this.name, this.email, this.isOffline = false});

  final String? name;
  final String? email;
  final bool isOffline;

  @override
  List<Object?> get props => [name, email, isOffline];
}

class AccountSignOut {
  const AccountSignOut.confirmationRequired(Object token)
    : confirmation = token;
  const AccountSignOut._signedOut() : confirmation = null;

  static const signedOut = AccountSignOut._signedOut();
  final Object? confirmation;
}
