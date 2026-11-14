abstract class EndPoints {
  static const BasicUrl = 'https://win-win-backend-bdvd.onrender.com/';
  static const logIn = 'api/sellers?populate=*&pagination[limit]=-1';
  static const createSeller = 'api/sellers';
  static const editSeller = 'api/sellers?populate=*';
  static const getProducts =
      'api/products?populate[seller][populate]=*&populate[images]=*&pagination[limit]=-1';
  static String getSellerById(int id) {
    return 'api/sellers/$id?populate=*';
  }

  static String updateSeller(int id) {
    return 'api/sellers/$id';
  }

  static const uploadImage = 'api/upload';
  static const createProduct = 'api/products';
}

abstract class ApiKeys {
  static const email = '';
  static const password = '';
  static const message = '';
  static const token = '';
  static const id = '';
  static const name = '';
  static const status = '';
  static const ErrorMessage = '';
}
