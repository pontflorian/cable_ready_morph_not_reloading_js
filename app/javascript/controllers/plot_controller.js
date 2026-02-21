import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
    static values = {
        x: Array,
        y: Array,
        timestamp: String
    }

    connect() {
        this.renderPlotly()
    }

    timestampValueChanged() { this.renderPlotly() }
    xValueChanged() { this.renderPlotly() }
    yValueChanged() { this.renderPlotly() }

    renderPlotly() {
        Plotly.newPlot( this.element, [{
            x: this.xValue,
            y: this.yValue }], {
            margin: { t: 0 } } );
    }
}
