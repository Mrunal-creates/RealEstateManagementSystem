import { LightningElement, wire } from 'lwc';

import searchProperties from
    '@salesforce/apex/PropertySearchController.searchProperties';

import { refreshApex } from
    '@salesforce/apex';

export default class PropertyListingPage
extends LightningElement {

    properties = [];

    wiredPropertiesResult;

    filters = {

        area: '',

        propertyType: '',

        minPrice: null,

        maxPrice: null

    };

    @wire(searchProperties, {

        area: '$filters.area',

        propertyType: '$filters.propertyType',

        minPrice: '$filters.minPrice',

        maxPrice: '$filters.maxPrice'

    })

    wiredProperties(result) {

        this.wiredPropertiesResult = result;

        if (result.data) {

            this.properties = result.data;

        }

        else if (result.error) {

            console.error(result.error);

        }
    }

    handleFilterChanged(event) {

        this.filters = {
            ...event.detail
        };
    }
}