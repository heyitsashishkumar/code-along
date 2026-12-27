import { LightningElement } from 'lwc';

export default class CustomerStatus extends LightningElement {
    orderCount = 12;
    get isNew() {
        return this.orderCount === 0;
    }
    get isRegular() {
        return this.orderCount < 10;
    }
    handleOrderChange(event) {
        this.orderCount = Number(event.target.value);
    }
    handleReset() {
        this.orderCount = 0;
    }
}