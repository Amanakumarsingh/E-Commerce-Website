package model;

public class CartItem extends Product {
    private int quantity;

    public CartItem() {
        super();
    }

    public CartItem(Product product, int quantity) {
        super(product.getId(), product.getName(), product.getDescription(), product.getPrice(), product.getCategory(), product.getImage());
        this.quantity = quantity;
    }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    
    public double getTotalPrice() {
        return this.getPrice() * this.quantity;
    }
}
