import { LightningElement } from 'lwc';

export default class ContactList extends LightningElement {
    contacts = [
        { Id: '1', Name: 'Ryan Walker' },
        { Id: '2', Name: 'Grace Walker' },
        { Id: '3', Name: 'Paul Green' },
        { Id: '4', Name: 'Nina Green' },
        { Id: '5', Name: 'Laura Hayes' },
        { Id: '6', Name: 'Zack King' }
    ];

    handleSelect(event) {
        console.log(event.detail);
    }
}