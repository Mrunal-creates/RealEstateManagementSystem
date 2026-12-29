import { LightningElement } from 'lwc';

import getOffers from
    '@salesforce/apex/OfferController.getOffers';

import updateOfferStatus from
    '@salesforce/apex/OfferController.updateOfferStatus';

import { ShowToastEvent } from
    'lightning/platformShowToastEvent';

export default class OfferTracker
extends LightningElement {

    propertyId = '';

    offers = [];

    handlePropertyChange(event) {

        this.propertyId = event.target.value;
    }

    loadOffers() {

        getOffers({

            propertyId: this.propertyId

        })

        .then(result => {

            this.offers = result;

        })

        .catch(error => {

            this.showMessage(
                'Error',
                error.body?.message || 'Unable to load offers.',
                'error'
            );

        });
    }

    handleAccept(event) {

        this.changeStatus(
            event.currentTarget.dataset.id,
            'Accepted'
        );
    }

    handleReject(event) {

        this.changeStatus(
            event.currentTarget.dataset.id,
            'Rejected'
        );
    }

    changeStatus(offerId, status) {

        updateOfferStatus({

            offerId: offerId,

            newStatus: status

        })

        .then(() => {

            this.showMessage(
                'Success',
                'Offer updated successfully.',
                'success'
            );

            this.loadOffers();

        })

        .catch(error => {

            this.showMessage(
                'Error',
                error.body?.message || 'Unable to update offer.',
                'error'
            );

        });
    }

    showMessage(title, message, variant) {

        this.dispatchEvent(

            new ShowToastEvent({

                title,

                message,

                variant

            })

        );
    }
}