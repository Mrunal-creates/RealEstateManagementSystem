import { LightningElement } from 'lwc';

export default class PropertySearchFilter
extends LightningElement {

    area = '';

    propertyType = '';

    minPrice = '';

    maxPrice = '';

    typeOptions = [

        { label: 'All', value: '' },

        { label: 'Residential', value: 'Residential' },

        { label: 'Commercial', value: 'Commercial' }

    ];

    handleAreaChange(event) {

        this.area = event.target.value;
    }

    handleTypeChange(event) {

        this.propertyType = event.detail.value;
    }

    handleMinChange(event) {

        this.minPrice = event.target.value;
    }

    handleMaxChange(event) {

        this.maxPrice = event.target.value;
    }

    applyFilters() {

        this.dispatchEvent(

            new CustomEvent(
                'filterchanged',
                {

                    detail: {

                        area: this.area,

                        propertyType: this.propertyType,

                        minPrice:
                            this.minPrice === ''
                            ? null
                            : Number(this.minPrice),

                        maxPrice:
                            this.maxPrice === ''
                            ? null
                            : Number(this.maxPrice)

                    }

                }
            )

        );
    }
}