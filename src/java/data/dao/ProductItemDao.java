package data.dao;

import model.Product;
import model.ProductItem;
import java.util.List;

public interface ProductItemDao {
    Product findProductById(int id);
    List<ProductItem> findImagesByProductId(int productId);
    void insertProduct(Product product);
    void insertImage(int productId, String image);
    void insertItem(int productId, String image, String note);
}
