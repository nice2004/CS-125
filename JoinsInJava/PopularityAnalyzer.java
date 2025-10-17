/**
 * Westmont College Fall 2025 CS 125 Database Design
 * Motivation: Joins in Java Assignment
 * Original Assignment from Cal Poly SLO
 *
 * @author Dr. Clinton Staley cstaley@uaustin.org
 * @author Asst. Prof. Mike Ryu mryu@westmont.edu
 * @author Nice Teta Hirwa nhirwa@westmont.edu
 * skilled
 * @author Grace Yishak gyishak@westmont.edu
 */

import javax.sound.sampled.Line;
import java.io.IOException;
import java.util.*;

/**
 * This class demonstrates how to perform SQL JOIN-like operations in Java.
 * It analyzes retail store data to find the most popular products and customers with the most varied purchases.
 * The purpose is to show the complexity of implementing database operations in an imperative language.
 */
public class PopularityAnalyzer {
  /**
   * Maximum gap between generated IDs to ensure uniqueness
   */
  static final int MAX_GAP = 1000000;
  /**
   * Number of top items to display in results
   */
  static final int TOP_MOST = 25;
  /**
   * Random generator for ID gaps
   */
  static Random idGap;

  /**
   * Prints the results of the sales analysis.
   * This includes the TOP_MOST most popular products and the TOP_MOST customers with the most varied purchases.
   *
   * @param popList List of ProductPopularity objects sorted by popularity
   * @param divList List of PurchaseDiversity objects sorted by diversity
   */
  private static void printResults(List<ProductPopularity> popList, List<PurchaseDiversity> divList) {
    System.out.println("25 most popular products:");
    for (int i = 0; i < 25; i++) {
      System.out.printf(popList.get(i).toString() + " " + popList.get(i).num);
    }

    System.out.println("25 most varied buyer:");
    for (int i = 0; i < 25; i++) {
      System.out.printf(divList.get(i).toString() + " " + divList.get(i).purchaseNumber);
    }

  }
  /**
   * Analyzes the sales data to find the most popular products and customers with the most varied purchases.
   * This is the main method you need to implement to perform the "JOIN" operations in Java.
   *
   * @param customers List of all customers
   * @param receipts  List of all receipts
   * @param lineItems List of all line items (products on receipts)
   * @param products  List of all products
   */
  private static void analyzeSales(List<Customer> customers, List<Receipt> receipts,
                                   List<LineItem> lineItems, List<Product> products) {

    // NOTE: Depending on how you implement, you may not need all four parameters

    // Suggested implementation steps:
    // 1. Create a map from receipt IDs to customer IDs
    // 2. Create maps for product popularity and customer purchase diversity
    // 3. Process line items to build the relationships
    // 4. Sort the results
    // 5. Print the results using the printResults method
    Map<Long, Long> receiptTocust = new HashMap<>();
    for (Receipt receipt : receipts) {
      receiptTocust.put(receipt.id, receipt.customerId);
    }

    Map<String, Set<Long>> productsPop = new HashMap<>();


    Map<Long, Set<String>> customerPop = new HashMap<>();
    for (LineItem lineItem : lineItems) {
      String productId = lineItem.productId;
      Long custID = receiptTocust.get(lineItem.receiptId);
      if (custID != null) {
        productsPop.computeIfAbsent(productId, k -> new HashSet<>()).add(custID);
        customerPop.computeIfAbsent(custID, v -> new HashSet<>()).add(productId);
      }

    }

    List<PurchaseDiversity> diversityList = new ArrayList<>();

    for (var entry : customerPop.entrySet()) {
      PurchaseDiversity newObs = new PurchaseDiversity(entry.getKey(), entry.getValue().size());
      diversityList.add(newObs);
    }

    List<ProductPopularity> prodPop = new ArrayList<>();

    for (var entry : productsPop.entrySet()) {
      ProductPopularity ppo = new ProductPopularity(entry.getKey(), entry.getValue().size());
      prodPop.add(ppo);
    }

    Collections.sort(diversityList);
    Collections.sort(prodPop);
    printResults(prodPop, diversityList);

    printResults(prodPop, diversityList);

  }

  /**
   * Reads input data, generates test data, and calls the analyzeSales method.
   * You do not need to modify this method.
   *
   * @param args Command line arguments (not used)
   * @throws IOException If there's an error reading input
   */
  public static void main(String[] args) throws IOException {
    // Start timing the entire program execution
    final long beforeAll = System.currentTimeMillis();

    // Constants for generating test data
    final int numFlavors = 5, numKinds = 7, numNames = 11;

    // Initialize lists to store our data model objects
    List<Product> products = new LinkedList<>();
    List<LineItem> lineItems = new LinkedList<>();
    List<Receipt> receipts = new LinkedList<>();
    List<Customer> customers = new LinkedList<>();

    // Set up input scanner and variables
    Scanner in = new Scanner(System.in);
    Random rnd;
    int numCsts, maxRcts, maxItems, c, prd, numPrds, numRcts, numItems;
    Customer cst;
    Receipt rct;

    // Read the random seed from input and initialize random generators
    int seed = in.nextInt();
    rnd = new Random(seed);
    idGap = new Random(seed);

    // Process each test case in the input
    while (in.hasNextInt()) {
      // Read parameters for this test case
      numCsts = in.nextInt();    // Number of customers
      maxRcts = in.nextInt();    // Maximum receipts per customer
      maxItems = in.nextInt();   // Maximum items per receipt
      numPrds = in.nextInt();    // Number of products

      // Generate products with IDs, flavors, and kinds
      for (prd = 0; prd < numPrds; prd++)
        products.add(new Product("Prd" + prd, "Flavor" + prd % numFlavors, "Kind" + prd % numKinds));

      // Generate customers, receipts, and line items
      for (c = 0; c < numCsts; c++) {
        // Create a customer with a first and last name
        customers.add(cst = new Customer("First" + c % numNames, "Last" + c % numNames));

        // Generate a random number of receipts for this customer
        numRcts = rnd.nextInt(maxRcts);
        while (numRcts-- > 0) {
          // Create a receipt for this customer
          receipts.add(rct = new Receipt(cst.id));

          // Generate a random number of line items for this receipt
          numItems = rnd.nextInt(maxItems);
          while (numItems-- > 0) {
            // Add a line item with a random product to this receipt
            lineItems.add(new LineItem(rct.id, "Prd" + rnd.nextInt(numPrds)));
          }
        }
      }

      // Time the execution of the student's code
      final long beforeMyCode = System.currentTimeMillis();
      analyzeSales(customers, receipts, lineItems, products);
      final long afterMyCode = System.currentTimeMillis();
      System.out.println("\nYour code took: " + (afterMyCode - beforeMyCode) + "ms");
    }

    // Print the total execution time
    final long afterAll = System.currentTimeMillis();
    System.out.println("Everything took: " + (afterAll - beforeAll) + "ms\n");
  }

  /**
   * Represents a customer who makes purchases at the store.
   * Each customer has a unique ID and a name.
   */
  static public class Customer {
    /**
     * Counter for generating unique customer IDs
     */
    public static long nextId = 0;
    /**
     * Unique identifier for the customer
     */
    public long id;
    /**
     * Customer's first name
     */
    public String firstName;
    /**
     * Customer's last name
     */
    public String lastName;

    /**
     * Creates a new customer with the given name.
     * Generates a unique ID for the customer.
     *
     * @param fName The customer's first name
     * @param lName The customer's last name
     */
    public Customer(String fName, String lName) {
      // Generate a unique ID with a random gap to simulate real-world distributed systems
      nextId += idGap.nextInt(MAX_GAP);
      id = nextId;
      firstName = fName;
      lastName = lName;
    }
  }

  /**
   * Represents a purchase transaction (receipt) made by a customer.
   * Each receipt has a unique ID and is associated with a specific customer.
   */
  static public class Receipt {
    /**
     * Counter for generating unique receipt IDs
     */
    public static long nextId = 0;
    /**
     * Unique identifier for the receipt
     */
    public long id;
    /**
     * ID of the customer who made this purchase
     */
    public long customerId;

    /**
     * Creates a new receipt for the specified customer.
     * Generates a unique ID for the receipt.
     *
     * @param cId The ID of the customer who made this purchase
     */
    public Receipt(long cId) {
      // Generate a unique ID with a random gap to simulate real-world distributed systems
      nextId += idGap.nextInt(MAX_GAP);
      id = nextId;
      customerId = cId;
    }
  }

  /**
   * Represents an individual product on a receipt.
   * Links a product to a specific receipt, forming the many-to-many relationship
   * between products and receipts.
   */
  static public class LineItem {
    /**
     * ID of the receipt this line item belongs to
     */
    public long receiptId;
    /**
     * ID of the product purchased
     */
    public String productId;

    /**
     * Creates a new line item linking a product to a receipt.
     *
     * @param rId The ID of the receipt
     * @param pId The ID of the product
     */
    public LineItem(long rId, String pId) {
      receiptId = rId;
      productId = pId;
    }
  }

  /**
   * Represents a product that can be purchased at the store.
   * Each product has a unique ID, kind, and flavor.
   */
  static public class Product {
    /**
     * Unique identifier for the product
     */
    public String id;
    /**
     * The kind/category of the product
     */
    public String kind;
    /**
     * The flavor variant of the product
     */
    public String flavor;

    /**
     * Creates a new product with the specified attributes.
     *
     * @param id     The unique identifier for the product
     * @param kind   The kind/category of the product
     * @param flavor The flavor variant of the product
     */
    public Product(String id, String kind, String flavor) {
      this.id = id;
      this.kind = kind;
      this.flavor = flavor;
    }
  }

  /**
   * Represents the popularity of a product based on how many unique customers have purchased it.
   * The primary purpose of this class is to establish the sorting order between different Product Popularity.
   */
  static public class ProductPopularity implements Comparable<ProductPopularity> {
    /**
     * Creates a new ProductPopularity object for a specific product.
     */
    String productID;
    int num;

    public ProductPopularity(String productID, int num) {
      this.productID = productID;
      this.num = num;
    }

    /**
     * Compares this product's popularity with another product's popularity.
     * Products with more customers should be considered "less than" so they come first when sorted.
     * If two products have the same number of customers, sort by product ID.
     *
     * @param other The other ProductPopularity to compare with
     * @return negative if this product is more popular, positive if less popular,
     * or compare by product ID if equally popular
     */
    @Override
    public int compareTo(ProductPopularity other) {
      if (other.num > this.num) {
        return 1;
      } else if (other.num < this.num) {
        return -1;
      } else {

        return this.productID.compareTo(other.productID);
      }

    }
  }

  /**
   * Represents the diversity of products purchased by a customer.
   * The primary purpose of this class is to establish the sorting order between different Purchase Diversity.
   */
  static public class PurchaseDiversity implements Comparable<PurchaseDiversity> {

    /**
     * Creates a new PurchaseDiversity object for a specific customer.
     *
     */
    long customerID;
    int purchaseNumber;

    public PurchaseDiversity(long customerID, int purchaseNumber) {
      this.customerID = customerID;
      // this.diverse = diverse;
      this.purchaseNumber = purchaseNumber;
    }

    /**
     * Compares this customer's purchase diversity with another customer's purchase diversity.
     * Customers with more diverse products should be considered "less than" so they come first when sorted.
     * If two customers have the same number of unique products, sort by customer ID.
     *
     * @param other The other PurchaseDiversity to compare with
     * @return negative if this customer has more diverse purchases, positive if less diverse,
     * or compare by customer ID if equally diverse
     */
    @Override
    public int compareTo(PurchaseDiversity other) {
      if (other.purchaseNumber > this.purchaseNumber) {
        return 1;
      } else if (other.purchaseNumber < this.purchaseNumber) {
        return -1;
      } else {
        if (other.customerID > this.customerID) {
          return 1;
        } else if (other.customerID < this.customerID) {
          return -1;
        }
      }
      return 0;
    }
  }
}
