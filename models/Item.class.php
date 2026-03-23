<?php

class Item extends Dbhandler{

  private $itemID;
  private $name;
  private $brand;
  private $description;
  private $category;
  private $sellingPrice;
  private $quantityInStock;
  private $image;

  private $reviews = [];
  

  public const CATEGORY = ["PC Packages", "Monitor & Audio", "Peripherals"];
  public const CATEGORY_ICON = ["computer", "airplay headset", "mouse"];

  function __construct($itemID)
  {
    /** @var int $itemID */
    $this->itemID = $itemID;
    $this->initData();
  }

  public function setItem(){
    $this->setData();
  }

  protected function initData(){
    $sql = "SELECT * FROM Items WHERE ItemID = $this->itemID";
    $result = $this->conn()->query($sql) or die($this->conn()->error);

    $row = $result->fetch_assoc();
    $this->name = $row["Name"];
   
    $this->description = $row["Description"];
    $this->category = $row["Category"];
    $this->sellingPrice = $row["SellingPrice"];
    $this->quantityInStock = $row["QuantityInStock"];
    $this->image = $row["Image"];
  }

  // copy reviews and ratings from database
 

  // check whether this item has any reviews
  public function HasReviews()
  {
    if (isset($this->reviews) && count($this->reviews) > 0) return true;
    return false;
  }

  public function checkSoldCount()
  {
    $sql = "SELECT SUM(OI.Quantity), O.CartFlag FROM OrderItems OI, Orders O
      WHERE ItemID = $this->itemID AND OI.OrderID = O.OrderID AND CartFlag = 0";

    $result = $this->conn()->query($sql) or die($this->conn()->error);

    while ($row = $result->fetch_assoc())
    
    return $row["SUM(OI.Quantity)"];
  }

  // copy object data to database
  public function setData()
  {
    $sql = "UPDATE Items SET
      Name = '$this->name',
     
      Description = '$this->description',
      Category = $this->category,
      SellingPrice = $this->sellingPrice,
      QuantityInStock = $this->quantityInStock
      WHERE ItemID = $this->itemID";

    $this->conn()->query($sql) or die($this->conn()->error);
  }

  public function setSellingPrice($sellingPrice) { $this->sellingPrice = $sellingPrice; }
  public function setQuantityInStock($quantityInStock) { $this->quantityInStock = $quantityInStock; }

  public function getItemID() { return $this->itemID; }
  public function getName() { return $this->name; }

  public function getDescription() { return $this->description; }
  public function getCategory() { return $this->category; }
  public function getSellingPrice() { return $this->sellingPrice; }
  public function getQuantityInStock() { return $this->quantityInStock; }
  public function getImage() { return $this->image; }
 
 
}