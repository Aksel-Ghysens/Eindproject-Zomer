/* Shopping cart add */

let renderCart;

function getCart() {
    let savedText = localStorage.getItem('shoppingCart');
    if (savedText != null) {
        return JSON.parse(savedText);
    } else {
        return [];
    }
}

function saveCart(currentCartList) {
    let textToSave = JSON.stringify(currentCartList);
    localStorage.setItem('shoppingCart', textToSave);
}

function updateCartBadge() {
    let badge = document.getElementById('cartCount');
    if (badge == null) {
        return;
    }
    
    let currentCart = getCart();
    let totalItemsCounter = 0;
    
    for (let i = 0; i < currentCart.length; i++) {
        let currentItem = currentCart[i];
        totalItemsCounter = totalItemsCounter + currentItem.quantity;
    }
    
    if (totalItemsCounter > 0) {
        badge.innerText = totalItemsCounter;
        badge.style.display = 'block';
    } else {
        badge.style.display = 'none';
    }
}

function addToCart(newProduct) {
    let currentCart = getCart();
    let foundExistingItem = false;
    
    for (let i = 0; i < currentCart.length; i++) {
        let currentItem = currentCart[i];
        if (currentItem.id == newProduct.id) {
            currentItem.quantity = currentItem.quantity + 1;
            foundExistingItem = true;
        }
    }
    
    if (foundExistingItem == false) {
        newProduct.quantity = 1;
        currentCart.push(newProduct);
    }
    
    saveCart(currentCart);
    updateCartBadge();
}

// Global Click Listener for Add to Cart Buttons
document.addEventListener('click', function(event) {
    if (event.target && event.target.classList.contains('add-to-cart')) {
        let buttonHTML = event.target;
        
        let productID = buttonHTML.getAttribute('data-id');
        let productName = buttonHTML.getAttribute('data-name');
        let productPriceText = buttonHTML.getAttribute('data-price');
        let productImage = buttonHTML.getAttribute('data-image');
        
        let selectedProduct = {
            id: productID,
            name: productName,
            price: parseFloat(productPriceText),
            image: productImage
        };
        
        addToCart(selectedProduct);
        
        if (typeof renderCart == 'function') {
            renderCart();
        }
    }
});

// Cart Page Layout Logic
let cartContainer = document.getElementById('cartItemsContainer');

if (cartContainer != null) {
    
    renderCart = function() {
        let currentCart = getCart();
        cartContainer.innerHTML = '';
        
        if (currentCart.length == 0) {
            cartContainer.innerHTML = '<div class="styled-text"><p>Your shopping cart is empty.</p></div>';
            return;
        }
        
        for (let i = 0; i < currentCart.length; i++) {
            let item = currentCart[i];
            let rowTotalPrice = item.price * item.quantity;
            let formattedPriceText = rowTotalPrice.toFixed(2).replace('.', ',');
            
            let cardHTML = `
                <div class="cart-card" data-id="${item.id}">
                    <div class="cart-left">
                        <div class="cart-tag"><p>${item.name}</p></div>
                        <div class="cart-photo"><img src="${item.image}" alt="${item.name}"></div>
                    </div>
                    <div class="cart-add-product">
                        <button class="quantity-btn decrease">-</button>
                        <span class="quantity-value">${item.quantity}</span>
                        <button class="quantity-btn increase">+</button>
                    </div>
                    <div class="price-smaller">
                        <p>€ ${formattedPriceText}</p>
                    </div>
                </div>
            `;
            cartContainer.insertAdjacentHTML('beforeend', cardHTML);
        }
    };
    
    // Plus and Minus button logic inside the Cart page
    cartContainer.addEventListener('click', function(event) {
        if (!event.target.classList.contains('quantity-btn')) {
            return;
        }
        
        let cardWrapper = event.target.closest('.cart-card');
        let clickedProductID = cardWrapper.getAttribute('data-id');
        let currentCart = getCart();
        
        for (let i = 0; i < currentCart.length; i++) {
            let item = currentCart[i];
            
            if (item.id == clickedProductID) {
                if (event.target.classList.contains('increase')) {
                    item.quantity = item.quantity + 1;
                } else if (event.target.classList.contains('decrease')) {
                    item.quantity = item.quantity - 1;
                    if (item.quantity <= 0) {
                        currentCart.splice(i, 1);
                    }
                }
            }
        }
        
        saveCart(currentCart);
        renderCart();
        updateCartBadge();
    });
    
    renderCart();
}

updateCartBadge();

/* Shopping cart increment/decrement */

const decreaseButton = document.getElementById('decrease');
const increaseButton = document.getElementById('increase');
const quantityText = document.getElementById('quantity');
const priceText = document.getElementById('price');
const cartCard = document.getElementById('cartCard');
const cartBuy = document.getElementById('cartBuy')

let count = 1;
const basePrice = 4465.76;

increaseButton.addEventListener('click', function() {
    count = count + 1;
    quantityText.textContent = count;
    
    let totalPrice = basePrice * count;
    priceText.textContent = "€ " + totalPrice.toFixed(2).replace(".", ",");
});

decreaseButton.addEventListener('click', function() {
    count = count - 1;
    
    if (count === 0) {
        cartCard.remove();
        cartBuy.remove()
    } else {
        quantityText.textContent = count;
        let totalPrice = basePrice * count;
        priceText.textContent = "€ " + totalPrice.toFixed(2).replace(".", ",");
    }
});