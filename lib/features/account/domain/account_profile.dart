import 'package:equatable/equatable.dart';

class AccountProfile extends Equatable {
  const AccountProfile({this.name, this.email, this.isOffline = false});

  final String? name;
  final String? email;
  final bool isOffline;

  @override
  List<Object?> get props => [name, email, isOffline];
}

enum AccountSignOut { confirmationRequired, signedOut }
