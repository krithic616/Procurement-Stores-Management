-- 01_stock_balance
SELECT item_id, SUM(quantity) AS balance_qty FROM stock_transactions GROUP BY item_id ORDER BY item_id;

-- 02_low_stock
SELECT i.item_id,i.item_name,COALESCE(SUM(t.quantity),0) AS balance_qty,i.reorder_level FROM items i LEFT JOIN stock_transactions t USING(item_id) GROUP BY i.item_id HAVING balance_qty<=i.reorder_level;

-- 03_monthly_po_value
SELECT substr(po.order_date,1,7) month,round(sum(l.quantity_ordered*l.unit_price_inr*(1+l.tax_rate)),2) expenditure_inr FROM purchase_orders po JOIN po_lines l USING(po_id) GROUP BY month ORDER BY month;

-- 04_open_pos
SELECT po_id,supplier_id,expected_date,status FROM purchase_orders WHERE status IN ('Open','Partially Received','Overdue') ORDER BY expected_date;

-- 05_supplier_quote_count
SELECT s.supplier_id,s.supplier_name,count(q.quotation_id) quotations FROM suppliers s LEFT JOIN quotations q USING(supplier_id) GROUP BY s.supplier_id ORDER BY quotations DESC;

-- 06_po_totals
SELECT po_id,round(sum(quantity_ordered*unit_price_inr*(1+tax_rate)),2) total_inr FROM po_lines GROUP BY po_id;

-- 07_asset_location
SELECT l.location_name,count(a.asset_id) asset_count,sum(a.asset_value_inr) value_inr FROM locations l LEFT JOIN assets a USING(location_id) GROUP BY l.location_id;

-- 08_duplicate_invoices
SELECT invoice_no,count(*) n FROM goods_receipts GROUP BY invoice_no HAVING n>1;

-- 09_stock_discrepancies
SELECT verification_id,item_id,book_qty,physical_qty,physical_qty-book_qty variance FROM stock_verifications WHERE book_qty<>physical_qty;

-- 10_return_volume
SELECT supplier_id,count(*) return_count,sum(quantity) returned_qty FROM purchase_returns GROUP BY supplier_id ORDER BY returned_qty DESC;

-- 11_report
SELECT status,count(*) record_count FROM purchase_orders GROUP BY status;

-- 12_report
SELECT department_id,count(*) requisition_count FROM requisitions GROUP BY department_id;

-- 13_report
SELECT category,count(*) items FROM items GROUP BY category;

-- 14_report
SELECT transaction_type,sum(quantity) quantity FROM stock_transactions GROUP BY transaction_type;

-- 15_report
SELECT supplier_id,count(*) po_count FROM purchase_orders GROUP BY supplier_id;

-- 16_report
SELECT strftime('%Y-%m',receipt_date) month,count(*) receipts FROM goods_receipts GROUP BY month;

-- 17_report
SELECT inspection_status,count(*) receipts FROM goods_receipts GROUP BY inspection_status;

-- 18_report
SELECT department_id,sum(annual_budget_inr) budget_inr FROM departments GROUP BY department_id;

-- 19_report
SELECT status,count(*) assets FROM assets GROUP BY status;

-- 20_report
SELECT reason,count(*) returns FROM purchase_returns GROUP BY reason;

-- 21_inventory_valuation
SELECT i.item_id, i.unit_cost_inr*COALESCE(sum(t.quantity),0) value_inr FROM items i LEFT JOIN stock_transactions t USING(item_id) GROUP BY i.item_id;

-- 22_negative_stock
SELECT item_id,sum(quantity) balance FROM stock_transactions GROUP BY item_id HAVING balance<0;

-- 23_zero_stock
SELECT i.item_id FROM items i LEFT JOIN stock_transactions t USING(item_id) GROUP BY i.item_id HAVING COALESCE(sum(t.quantity),0)=0;

-- 24_department_spend
SELECT p.department_id,sum(l.quantity_ordered*l.unit_price_inr*(1+l.tax_rate)) gross FROM purchase_orders p JOIN po_lines l USING(po_id) GROUP BY p.department_id;

-- 25_supplier_spend
SELECT p.supplier_id,sum(l.quantity_ordered*l.unit_price_inr*(1+l.tax_rate)) gross FROM purchase_orders p JOIN po_lines l USING(po_id) GROUP BY p.supplier_id;

-- 26_receipt_timeliness
SELECT p.supplier_id,avg(g.receipt_date<=p.expected_date) on_time_share FROM purchase_orders p JOIN goods_receipts g USING(po_id) GROUP BY p.supplier_id;

-- 27_lead_time
SELECT p.po_id, min(julianday(g.receipt_date)-julianday(p.order_date)) first_receipt_days FROM purchase_orders p JOIN goods_receipts g USING(po_id) GROUP BY p.po_id;

-- 28_unreceived_orders
SELECT p.po_id FROM purchase_orders p LEFT JOIN goods_receipts g USING(po_id) WHERE g.grn_id IS NULL;

-- 29_inspection_rejections
SELECT grn_id,sum(rejected_qty) rejected FROM inspections GROUP BY grn_id HAVING rejected>0;

-- 30_quote_comparison
SELECT requisition_id,min(quoted_unit_price_inr) lowest,max(quoted_unit_price_inr) highest FROM quotations GROUP BY requisition_id;

-- 31_pending_requisitions
SELECT * FROM requisitions WHERE status='Pending';

-- 32_location_stock
SELECT location_id,item_id,sum(quantity) balance FROM stock_transactions GROUP BY location_id,item_id;

-- 33_asset_department
SELECT department_id,sum(asset_value_inr) value FROM assets GROUP BY department_id;

-- 34_receipt_before_order
SELECT g.grn_id FROM goods_receipts g JOIN purchase_orders p USING(po_id) WHERE g.receipt_date<p.order_date;

-- 35_budget_comparison
SELECT d.department_id,d.annual_budget_inr,COALESCE(sum(l.quantity_ordered*l.unit_price_inr*(1+l.tax_rate)),0) ordered FROM departments d LEFT JOIN purchase_orders p USING(department_id) LEFT JOIN po_lines l USING(po_id) GROUP BY d.department_id;
