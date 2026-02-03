import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static values = {
        x: Array,
        y: Array
    }

    connect() {
        Plotly.newPlot( this.element, [{
            x: this.xValue,
            y: this.yValue }], {
            margin: { t: 0 } } );
    }
}
