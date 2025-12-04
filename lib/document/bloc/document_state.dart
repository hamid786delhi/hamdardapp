import 'package:equatable/equatable.dart';
import 'package:humdard/document/model/document_response_model.dart';

abstract class DocumentState extends Equatable {
  const DocumentState();
  @override
  List<Object?> get props => [];
}

class InitialState extends DocumentState {}

class LoadingState extends DocumentState {}

class DocumentResponse extends DocumentState {
  final DocumentResponseModel responseModel;

  const DocumentResponse(this.responseModel);
}

class NoInternetConnection extends DocumentState {}

class ErrorDataState extends DocumentState {
  final String errorMsg;
  const ErrorDataState(this.errorMsg);
}

class ErrorState extends DocumentState {
  final String errorMsg;
  const ErrorState(this.errorMsg);
}
