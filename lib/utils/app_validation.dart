class AppValidation{
  AppValidation._();

  static String validateTitle(String? value){
    if(value == null || value.isEmpty){
      return 'Title is required';
    }
    if(value.length < 3){
      return 'Title must be at least 3 characters';
    }
    if(value.length > 50){
      return 'Title must be less than 50 characters';
    }
    return '';
  }

  static String validateContent(String? value){
    if(value == null || value.isEmpty){
      return 'Content is required';
    }
    if(value.length < 5){
      return 'Content must be at least 5 characters';
    }
    if(value.length > 500){
      return 'Content must be less than 500 characters';
    }
    return '';
  }
}