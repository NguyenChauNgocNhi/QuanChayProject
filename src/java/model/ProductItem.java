package model;

import java.sql.ResultSet;
import java.sql.SQLException;

public class ProductItem {
    private int id;
    private int productId;
    private String image;
    private String note;  // mô tả từ bản item

    public ProductItem(int id, int productId, String image, String note) {
        this.id = id;
        this.productId = productId;
        this.image = image;
        this.note = note;
    }

    public ProductItem(ResultSet rs) throws SQLException {
        this.id = rs.getInt("id");
        this.productId = rs.getInt("product_id");
        this.image = rs.getString("image");
        this.note = rs.getString("note");
    }

    public int getId() { 
        return id; 
    }
    public int getProductId() { 
        return productId; 
    }
    public String getImage() { 
        return image; }
    public String getNote() { 
        return note; 
    }

    public void setId(int id) { 
        this.id = id; 
    }
    public void setProductId(int productId) { 
        this.productId = productId; 
    }
    public void setImage(String image) { 
        this.image = image; 
    }
    public void setNote(String note) { 
        this.note = note; 
    }
}
