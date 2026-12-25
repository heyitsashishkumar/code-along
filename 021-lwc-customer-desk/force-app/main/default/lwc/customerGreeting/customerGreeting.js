import { LightningElement } from 'lwc';

export default class CustomerGreeting extends LightningElement {
    name = 'Ryan';

    handleNameChange(event) {
        this.name = event.target.value;
    }
}