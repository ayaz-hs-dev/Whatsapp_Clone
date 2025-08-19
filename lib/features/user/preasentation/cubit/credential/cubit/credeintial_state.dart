part of 'credeintial_cubit.dart';

sealed class CredeintialState extends Equatable {
  const CredeintialState();

  @override
  List<Object> get props => [];
}

final class CredeintialInitial extends CredeintialState {}

class CredentialLoading extends CredeintialState {
  @override
  List<Object> get props => [];
}

class CredentialSuccess extends CredeintialState {
  @override
  List<Object> get props => [];
}

class CredentialPhoneAuthSmsCodeReceived extends CredeintialState {
  @override
  List<Object> get props => [];
}

class CredentialPhoneAuthProfileInfo extends CredeintialState {
  @override
  List<Object> get props => [];
}

class CredentialFailure extends CredeintialState {
  @override
  List<Object> get props => [];
}
