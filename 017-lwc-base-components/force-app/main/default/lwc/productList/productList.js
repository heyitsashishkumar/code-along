import { LightningElement } from 'lwc';

export default class ProductList extends LightningElement {
    products = [
        { id: 1, name: 'Steel racks', price: '$12,000', inStock: true },
        { id: 2, name: 'Plastic crates', price: '$450', inStock: false },
        { id: 3, name: 'Packing tape', price: '$150', inStock: true },
        { id: 4, name: 'Bubble wrap', price: '$300', inStock: true }
    ];

    get inStockProducts() {
        return this.products.filter((p) => p.inStock);
    }

    get labels() {
        return this.inStockProducts.map((p) => ({
            id: p.id,
            text: `${p.name} - ${p.price}`
        }));
    }
}