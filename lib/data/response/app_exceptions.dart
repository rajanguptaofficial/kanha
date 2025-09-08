class AppExceptions implements Exception{

  final String? _message;
  final String? _prefix;
  AppExceptions([this._message, this._prefix]);

  @override
  String toString(){
    return '$_message';
  }
}

///handling different exceptions
class FetchDataException extends AppExceptions{

  FetchDataException([String? message, String? statusCode]) : super(message??'', 'Error');
}

///bad request
class BadRequestException extends AppExceptions{

  BadRequestException([String? message, String? statusCode]) : super(message??'', statusCode);
}

///unauthorised
class UnauthorisedException extends AppExceptions{

  UnauthorisedException([String? message, String? statusCode]) : super(message??'', statusCode);
}

///invalid input
class InvalidInputException extends AppExceptions{

  InvalidInputException([String? message, String? statusCode]) : super(message??'', statusCode);
}

///internal server
class InternalServerException extends AppExceptions{

  InternalServerException([String? message, String? statusCode]) : super(message??'', statusCode);
}

///no internet
class NoInternetException extends AppExceptions{

  NoInternetException([String? message, String? statusCode]) : super(message??'', statusCode);
}
