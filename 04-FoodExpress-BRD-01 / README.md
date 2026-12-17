## FoodExpress — Online Restaurant Ordering System (`BRD_01`)

A Business Requirements Document (BRD) and end-to-end process flow for **FoodExpress**, transitioning restaurant order intake from manual phone calls and WhatsApp to a structured digital ordering workflow covering customers, restaurant/kitchen staff, delivery partners, and payment/finance operations.

### Project Overview
* **Document ID & Version:** `BRD_01` (Version 1.0 — Draft)
* **Prepared By:** Manish Mishra
* **Domain:** Food & Restaurant Operations
* **Core Goal:** Digitise menu browsing, cart/checkout, payments (UPI, cards, net banking, and COD), order acceptance, kitchen preparation, delivery tracking, refunds, and daily/weekly/monthly reporting.

### Key Metrics & Exception Scenarios Tracked
* **Core KPIs:** Total Orders, Total Revenue, Average Order Value (`AOV = Total Revenue / Total completed orders`), Order Cancellation Rate (`(Cancelled orders / Total Orders) * 100`), Average Preparation Time, Average Delivery Time, Repeat Order Rate (`(Repeat Customers / Total Customers) * 100`), and CSAT.
* **Exception Scenarios Covered:** Payment failure, restaurant rejection, food item unavailable, customer cancellation, delivery partner unavailable/issue, and refund process failure (with Finance/Support escalation).

### End-to-End Process Flow

```mermaid
flowchart TD
  START([Start]) --> AUTH

  subgraph CUST["Customer"]
    AUTH[Register / Login] --> BROWSE[Browse Food Menu & Categories]
    BROWSE --> ITEM_AVAIL{Food Item Available?}
    ITEM_AVAIL -- No --> ITEM_UNAVAIL[Notify Unavailable / Suggest Alternative]
    ITEM_UNAVAIL --> BROWSE
    ITEM_AVAIL -- Yes --> ADD_CART[Select Food Items & Add to Cart]
    ADD_CART --> REVIEW_CART[Update & Review Cart / Checkout]
    REVIEW_CART --> ADDR[Enter Delivery Address]
    ADDR --> PAY_MODE[Select Payment Method: UPI / Card / Net Banking / COD]
    CUST_CANCEL{Cancelled by Customer?}
    CUST_CANCEL -- Yes --> CUST_CANCEL_ACT[Request Order Cancellation]
    NOTIFY_DONE[Receive Delivery Notification] --> FEEDBACK[Submit Feedback / CSAT]
    FEEDBACK --> END_DONE([End - Order Completed])
  end

  subgraph PAYFIN["Payment / Finance"]
    PAY_CHECK{Payment Successful?}
    PAY_CHECK -- No --> PAY_FAIL[Show Payment Failure & Retry]
    PAY_FAIL --> PAY_MODE
    PREPAID_CHECK_1{Prepaid Order?}
    PREPAID_CHECK_1 -- No --> END_CANCEL([End - Order Cancelled])
    PREPAID_CHECK_1 -- Yes --> REFUND_INIT_1[Initiate Refund]
    REFUND_INIT_1 --> REFUND_OK_1{Refund Successful?}
    REFUND_OK_1 -- Yes --> END_CANCEL
    REFUND_OK_1 -- No --> ESC_FIN_1[Escalate Refund to Finance & Support]
    ESC_FIN_1 --> END_CANCEL
    PREPAID_CHECK_2{Prepaid Order?}
    PREPAID_CHECK_2 -- No --> END_CANCEL
    PREPAID_CHECK_2 -- Yes --> REFUND_INIT_2[Initiate Refund]
    REFUND_INIT_2 --> REFUND_OK_2{Refund Successful?}
    REFUND_OK_2 -- Yes --> END_CANCEL
    REFUND_OK_2 -- No --> ESC_FIN_2[Escalate Refund to Finance & Support]
    ESC_FIN_2 --> END_CANCEL
    COD_CHECK{COD Payment Required?}
    COD_CHECK -- Yes --> COD_COLLECT[Collect COD Payment & Reconcile]
    COD_COLLECT --> COMPLETE_DEL[Confirm Delivery Completion]
    COD_CHECK -- No --> COMPLETE_DEL
  end

  subgraph RESTKIT["Restaurant & Kitchen"]
    GEN_ORDER[Generate Order & Alert Restaurant] --> REST_ACCEPT{Restaurant Accepts Order?}
    REST_ACCEPT -- No --> REST_REJECT[Reject Order & Cancel]
    REST_ACCEPT -- Yes --> SEND_KITCHEN[Send Order to Kitchen]
    SEND_KITCHEN --> PREP_FOOD[Prepare Food]
  end

  subgraph DELIV["Delivery"]
    ASSIGN_DP[Assign Delivery Partner] --> DP_AVAIL{Delivery Partner Available?}
    DP_AVAIL -- No --> DP_RETRY[Retry Assignment / Escalate to Support]
    DP_RETRY --> ASSIGN_DP
    DP_AVAIL -- Yes --> PICKUP[Pick Up Food & Update Status]
    PICKUP --> DP_ISSUE{Delivery Partner Issue / Cancellation?}
    DP_ISSUE -- Yes --> DP_REASSIGN[Reassign Delivery Partner / Escalate]
    DP_REASSIGN --> ASSIGN_DP
    DP_ISSUE -- No --> DELIVER[Deliver Order to Customer]
  end

  PAY_MODE --> PAY_CHECK
  PAY_CHECK -- Yes --> GEN_ORDER
  REST_REJECT --> PREPAID_CHECK_1
  PREP_FOOD --> CUST_CANCEL
  CUST_CANCEL_ACT --> PREPAID_CHECK_2
  CUST_CANCEL -- No --> ASSIGN_DP
  DELIVER --> COD_CHECK
  COMPLETE_DEL --> NOTIFY_DONE
