import { LightningElement } from "lwc";
import LuxuryHero from "@salesforce/resourceUrl/LuxuryHero";

export default class LuxuryHome extends LightningElement {
  get heroStyle() {
    return `background-image: url("${LuxuryHero}");`;
  }

  handleDiscover() {
    const introduction = this.template.querySelector(".introduction");

    if (introduction) {
      introduction.scrollIntoView({
        behavior: "smooth"
      });
    }
  }
}
