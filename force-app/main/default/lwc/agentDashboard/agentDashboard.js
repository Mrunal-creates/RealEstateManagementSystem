import { LightningElement, wire } from 'lwc';

import getDashboard from
    '@salesforce/apex/AgentDashboardController.getDashboard';

export default class AgentDashboard
extends LightningElement {

    dashboard = {

        totalDeals: 0,

        totalRevenue: 0,

        totalCommission: 0,

        totalVisits: 0

    };

    @wire(getDashboard)

    wiredDashboard({ data, error }) {

        if (data) {

            this.dashboard = data;

        }

        else if (error) {

            console.error(error);

        }
    }
}