import {renderCheckoutHeader } from './checkout/checkoutHeader.js';
import {renderOrderSummary} from './checkout/orderSummary.js';
import {renderPaymentSummary} from './checkout/paymentSummary.js';
import '../data/cart-oop.js';
import { loadProducts, loadProductsFetch } from '../data/products.js';
import { loadCart } from '../data/cart.js';

async function loadPage(){
  await loadProductsFetch();
  await new Promise((resolve)=>{  
        loadCart(()=>{
          resolve();
        });
      });

      
      renderCheckoutHeader();
      renderOrderSummary();
      renderPaymentSummary();
}
loadPage();
/*
Promise.all([
  loadProductsFetch(),
    
]).then(()=>{
});
*/
/*
.then((value)=>{
      console.log(value) ;
      return 
  }).then(()=>{
    
});
*/


/*
loadProducts(()=>{
  loadCart(()=>{
    renderCheckoutHeader();
    renderOrderSummary();
    renderPaymentSummary();
  });
});*/