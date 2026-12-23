import { LightningElement } from 'lwc';

export default class ProductList extends LightningElement {
    products = [
        { id: 1, name: 'Steel racks', price: '$12,000' },
        { id: 2, name: 'Plastic crates', price: '$450' },
        { id: 3, name: 'Packing tape', price: '$150' }
    ];
}