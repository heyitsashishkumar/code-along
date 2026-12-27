import { LightningElement } from 'lwc';

export default class CustomerName extends LightningElement {
    firstName = 'Ryan';
    lastName = 'Walker';
    get fullName() {
        return this.firstName + ' ' + this.lastName;
    }
    get greeting() {
        return `Hello, ${this.firstName} ${this.lastName}!`;
    }

    handleFirstNameChange(event) {
        this.firstName = event.target.value;
    }
}