import { LightningElement, api } from 'lwc';

import bookVisit from
    '@salesforce/apex/PropertyController.bookVisit';

import { ShowToastEvent } from
    'lightning/platformShowToastEvent';

export default class PropertyCard extends LightningElement {

    @api property;

    handleBookVisit() {

        const visitDate = new Date();

        visitDate.setDate(
            visitDate.getDate() + 2
        );

        bookVisit({

            propertyId: this.property.Id,

            visitDate: visitDate.toISOString()

        })

        .then(() => {

            this.dispatchEvent(
                new ShowToastEvent({

                    title: 'Success',

                    message: 'Visit request submitted.',

                    variant: 'success'

                })
            );

        })

        .catch(error => {

            this.dispatchEvent(
                new ShowToastEvent({

                    title: 'Error',

                    message:
                        error.body?.message ||
                        'Unable to book visit.',

                    variant: 'error'

                })
            );

        });
    }
}