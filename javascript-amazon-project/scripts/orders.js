import { orders } from '../data/orderStorage.js';
import { formatCurrency } from './utils/money.js';

const grid = document.querySelector('.orders-grid');
const orderTemplate = grid.querySelector('.order-container');

function formatDate(date) {
  return new Date(date).toLocaleDateString('en-US', {
    month: 'long',
    day: 'numeric'
  });
}

orders.forEach(order => {
  const container = orderTemplate.cloneNode(true);

  container.querySelector('.order-date div:last-child')
    .textContent = formatDate(order.date);

  container.querySelector('.order-total div:last-child')
    .textContent = `$${formatCurrency(order.totalCents)}`;

  container.querySelector('.order-header-right-section div:last-child')
    .textContent = order.id;

  const detailsGrid = container.querySelector('.order-details-grid');

  const productTemplate = [...detailsGrid.children].slice(0, 3);

  detailsGrid.replaceChildren();

  order.items.forEach(item => {
    const [image, details, actions] = productTemplate.map(
      element => element.cloneNode(true)
    );

    image.querySelector('img').src = item.image;

    details.querySelector('.product-name')
      .textContent = item.name;

    details.querySelector('.product-delivery-date')
      .textContent = `Arriving on: ${formatDate(item.deliveryDate)}`;

    details.querySelector('.product-quantity')
      .textContent = `Quantity: ${item.quantity}`;

    detailsGrid.append(image, details, actions);
  });

  grid.insertBefore(container, orderTemplate);
});