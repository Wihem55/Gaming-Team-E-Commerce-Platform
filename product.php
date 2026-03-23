<!DOCTYPE  HTML PUBLIC "-//W3C//DTD HTML 4.01//EN"
  "http://www.w3.org/TR/html4/strict.dtd">
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" type="text/css" href="static/css/magnifier.css">
  <?php 
    include "header.php";
    require_once "includes/class_autoloader.php";
    require_once "includes/buy_or_cart.inc.php";

    $conn = new Dbhandler();

    if (isset($_GET["item_id"]))
    {
      $itemID = $_GET["item_id"];
      $item = new Item($itemID);

      $name = $item->getName(); 
    }
  ?>
  <title>donix — <?php echo htmlspecialchars($name) ?></title>
</head>
<body>
  <?php 
  // on this line, we are checking if the item id is set, if it is, we are setting the item id to the value of the item id
    if (isset($_GET["item_id"])){
      $itemID = $_GET["item_id"];
      // on this line, we are creating a new item object with the item id
      $image = $item->getImage();
      $description = $item->getDescription();
      $quantityInStock = $item->getQuantityInStock();
      $price = $item->getSellingPrice();
      $displayPrice =  number_format($price, 2)."DT" ;
      $category = $item->getCategory();
      $category = Item::CATEGORY[$category];


      // set amount of items to add into cart
      $cartQty = 0;
      if (isset($_GET["qty"])) $cartQty = $_GET["qty"];
      
      if (isset($_GET["buy_now"])){
        buyOrCart($conn, $quantityInStock, 1, $itemID, $price, $cart);
        echo("<script>location.replace('cart.php?member_id=$memberID');</script>");
        exit();
      }
      
      if ($cartQty > 0) {
        buyOrCart($conn, $quantityInStock, $cartQty, $itemID, $price, $cart);
        echo("<script>location.replace('product.php?item_id=$itemID');</script>");
        exit();
      }

    } else die("<h5 class='container white-text page-title' style='margin-top: 50px'>No item selected...</h5>");
  ?>

<input type="hidden" id="max-quantity" value=<?php echo($quantityInStock) ?>>
<div class="container" style="margin-top: 50px;">
  <div class="rounded-card-parent">
    <div class="card rounded-card">
 <!-- breadcrumb -->
      <a class="btn red darken-2" href="product_catalogue.php?query=" style='margin-left: 20px'>< BACK TO CATALOGUE</a>
      <form action="product.php" method="GET" style="padding-left: 10px;">
        <input type="hidden" name="item_id" value=<?php echo($itemID) ?>>
        <div class="row">
          <div class="col s4">   
            <a class="magnifier-thumb-wrapper demo">
      <!-- image -->
              <img id="thumb" style="max-height: 290px; max-width: 290px; margin-top: 30px" src="product_images/<?php echo($image); ?>"
              data-large-img-url="product_images/<?php echo($image); ?>"
              data-large-img-wrapper="preview">
            </a>
            <div class="magnifier-preview example heading" id="preview" style="width: 600px; height:450px"></div>
          </div>
          <div class="col s8">
            <div class="row">
              <table class="responsive-table">
                <tbody>
                  <!-- product name -->
                  <tr><h4 class="white-text"><?php echo($name); ?></h4></tr>
                  <tr>
                    <!-- product details -->
                    
                  </tr>
                  <!-- product price -->
                  <h4 class="amber-text"><?php echo($displayPrice); ?></h4>
                  <tr><th class='grey-text'>Description: </th>
                    <td>
                      <?php 
                      // on all these lines, we are exploding the description into an array, and then we are looping through the array and displaying each element of the array as a paragraph
                        $pTagDesc = explode(",", $description); 
                        foreach ($pTagDesc as $pDesc) {
                          echo "<p>$pDesc</p>";
                        }
                      ?>
                    </td>
                  </tr>
                  <!-- product category -->
                  <tr><th class='grey-text'>Category: </th><td><?php echo($category); ?></td></tr>
                </tbody>
              </table>
            </div>

            <div class="row input-field grid">
              <a style="margin-right: 10px"><p class="grey-text">Quantity:</p></a>          
              <button type="button" class="btn-small waves-effect waves-light red"
                onclick="subtractQty()">
                <i class="material-icons">remove</i>
              </button>

              <input id="qty" class="white-text" type="number" disabled
                style="padding: 10px; width: 5%;" value=0></input>
              <input id="sync-qty" name="qty" class="white-text" type="hidden" value=0></input>

              <button type="button" class="btn-small waves-effect waves-light green"
                onclick="addQty()">
                <i class="material-icons">add</i>
              </button>
              
              <div id="qtyHolder">
                <?php 
                  if ($quantityInStock < 6) echo("<a class='red-text' style='margin-left: 10px'>$quantityInStock items left!</a>"); 
                  else echo("<a class='grey-text' style='margin-left: 10px'>$quantityInStock items left</a>");
                ?>
              </div>
            </div>
            <div class="row grid" style="margin-right: 10px">
              <button type="submit" class="btn waves-effect waves-light " onclick="return addToCart()">
                <a class="white-text">
                  <i class="material-icons right">shopping_cart</i>
                  Add To Cart
                </a>
              </button>
              <input class="btn white-text waves-effect amber darken-4" type="submit" name="buy_now" style='margin-left: 10px' value="Buy Now">
            </div>
          </div>
        </div>
      </form>
    </div>
  </div>

  <div class="rounded-card-parent" style="margin-top: 50px;">
    <div class="card rounded-card">
      <h4 class="white-text" style="margin-bottom: 40px;">Reviews</h4>

     


<script type="text/javascript" src="static/js/product_page.js"></script>
<script type="text/javascript" src="static/js/Event.js"></script>
<script type="text/javascript" src="static/js/Magnifier.js"></script>

<?php include "footer.php"; ?>
</html>