part of 'detail_company_bloc.dart';

@immutable
abstract class DetailCompanyEvent extends Equatable {}

class FetchDetailCompany extends DetailCompanyEvent {
  FetchDetailCompany(this.body, {this.headers, this.extra, this.cacheStrategy});

  final DetailCompanyBody body;
  final Map<String, String>? headers;
  final dynamic extra;
  final CacheStrategy? cacheStrategy;

  @override
  List<Object?> get props => [body, headers, extra, cacheStrategy];
}

class CancelDetailCompany extends DetailCompanyEvent {
  CancelDetailCompany({this.extra});

  final dynamic extra;

  @override
  List<Object?> get props => [extra];
}
