import 'package:equatable/equatable.dart';
import '../../data/models/wallet_request_model.dart';

abstract class WalletEvent extends Equatable {
  const WalletEvent();

  @override
  List<Object> get props => [];
}

class LoadWallets extends WalletEvent {}

class RefreshWallets extends WalletEvent {}

class CreateWallet extends WalletEvent {
  final WalletRequestModel request;

  const CreateWallet(this.request);

  @override
  List<Object> get props => [request];
}

class UpdateWallet extends WalletEvent {
  final int id;
  final WalletRequestModel request;

  const UpdateWallet({required this.id, required this.request});

  @override
  List<Object> get props => [id, request];
}

class DeleteWallet extends WalletEvent {
  final int id;

  const DeleteWallet(this.id);

  @override
  List<Object> get props => [id];
}
