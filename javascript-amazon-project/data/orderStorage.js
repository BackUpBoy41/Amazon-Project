import { getProduct } from './products.js';
import { getDeliveryOption } from './deliveryOptions.js';
import dayjs from 'https://unpkg.com/supersimpledev@8.5.0/dayjs/esm/index.js';

export const orders = JSON.parse(localStorage.getItem('orders')) || [];

export function addOrder(cartItems, totalCents) {
  const order = {
    id: crypto.randomUUID(),
    date: new Date().toISOString(),
    totalCents: Math.round(totalCents),

    items: cartItems.map(item => {
      const product = getProduct(item.productId);
      const deliveryOption = getDeliveryOption(item.deliveryOptionId);

      return {
        productId: item.productId,
        name: product.name,
        image: product.image,
        quantity: item.quantity,
        deliveryDate: dayjs()
          .add(deliveryOption.deliveryDays, 'day')
          .toISOString()
      };
    })
  };

  orders.unshift(order);
  saveToStorage();
}

function saveToStorage() {
  localStorage.setItem('orders', JSON.stringify(orders));
}