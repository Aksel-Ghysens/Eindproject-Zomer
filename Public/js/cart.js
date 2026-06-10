document.addEventListener('click', function(event) {
    if (event.target.classList.contains('add-to-cart')) {
        const button = event.target;
        const product = {
            id: button.dataset.id,
            naam: button.dataset.name,
            prijs: parseFloat(button.dataset.price), // Parse float voor decimaal te maken
            afbeelding: button.dataset.image
        }
        saveCart(product)
        alert(`${product.naam} added!`)
    }
});

function saveCart(product) {
    let cart = JSON.parse(localStorage.getItem('cart')) || [];

    const existing = cart.find(item => item.id === product.id);

    if (existing) {
        existing.quantity++;
    } else {
        cart.push(product);
    }

    localStorage.setItem('cart', JSON.stringify(cart));
}

function addToCart() {
    const cartContainer = document.getElementById('cartItemsContainer');
    const cart = JSON.parse(localStorage.getItem('cart'));

    cartContainer.innerHTML = ""

    cart.forEach(item => {
        cartContainer.innerHTML += `<div class="cart-card">
                    <div class="cart-left">
                        <div class="cart-tag">
                            <div class="overflow-fix">
                                <p>${item.naam}</p>
                            </div>
                        </div>

                        <div class="cart-photo">
                            <img src="${item.afbeelding}" alt="${item.naam}">
                        </div>
                    </div>

                    <div class="cart-add-product">
                        <button id="decrease">-</button>
                        <span id="quantity">1</span>
                        <button id="increase">+</button>
                    </div>

                    <div class="price-smaller">
                        <p id="price">€ ${item.prijs}</p>
                    </div>
                </div>`
    });
}

document.addEventListener("DOMContentLoaded", addToCart);