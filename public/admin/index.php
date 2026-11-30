<?php
require_once __DIR__ . '/../../includes/init.php';
require_admin();

$statuses = [
    'received'  => t('admin.status.received'),
    'ready'     => t('admin.status.ready'),
    'picked_up' => t('admin.status.picked_up'),
    'cancelled' => t('admin.status.cancelled'),
];

// open days for the filter
$days = db()->query('SELECT id, open_date FROM open_days ORDER BY open_date')->fetchAll();

// filter from the URL, e.g. index.php?day=1&status=received
$dayId  = (int)($_GET['day'] ?? 0);
$status = $_GET['status'] ?? '';
if (!isset($statuses[$status])) {
    $status = '';
}

// orders
$where  = [];
$params = [];
if ($dayId > 0) {
    $where[]  = 'o.open_day_id = ?';
    $params[] = $dayId;
}
if ($status !== '') {
    $where[]  = 'o.status = ?';
    $params[] = $status;
}

$sql = "SELECT o.id, o.order_code, o.customer_name, o.pickup_time,
               o.total_items, o.total_price, o.status, od.open_date
        FROM orders o
        JOIN open_days od ON od.id = o.open_day_id";
if ($where) {
    $sql .= ' WHERE ' . implode(' AND ', $where);
}
$sql .= ' ORDER BY od.open_date, o.pickup_time, o.id';

$stmt = db()->prepare($sql);
$stmt->execute($params);
$orders = $stmt->fetchAll();

// how many of each bagel to make on that day (no cancelled orders)
$prep = [];
if ($dayId > 0) {
    $stmt = db()->prepare(
        "SELECT oi.product_name, SUM(oi.quantity) AS qty
         FROM order_items oi
         JOIN orders o ON o.id = oi.order_id
         WHERE o.open_day_id = ? AND o.status <> 'cancelled'
         GROUP BY oi.product_id, oi.product_name
         ORDER BY qty DESC"
    );
    $stmt->execute([$dayId]);
    $prep = $stmt->fetchAll();
}

$pageTitle = t('admin.orders.title') . t('admin.title_suffix');
require __DIR__ . '/../../includes/templates/header.php';
?>
<div class="admin-bar">
  <h1><?= h(t('admin.orders.title')) ?></h1>
  <form method="post" action="logout.php">
    <?= csrf_field() ?>
    <button type="submit"><?= h(t('admin.logout')) ?></button>
  </form>
</div>

<form class="filters" method="get" action="index.php">
  <label>
    <?= h(t('admin.orders.day')) ?>
    <select name="day">
      <option value="0"><?= h(t('admin.all')) ?></option>
      <?php foreach ($days as $d): ?>
        <option value="<?= h((string)$d['id']) ?>" <?= (int)$d['id'] === $dayId ? 'selected' : '' ?>>
          <?= h(format_date($d['open_date'])) ?>
        </option>
      <?php endforeach; ?>
    </select>
  </label>
  <label>
    <?= h(t('admin.orders.status')) ?>
    <select name="status">
      <option value=""><?= h(t('admin.all')) ?></option>
      <?php foreach ($statuses as $key => $label): ?>
        <option value="<?= h($key) ?>" <?= $key === $status ? 'selected' : '' ?>><?= h($label) ?></option>
      <?php endforeach; ?>
    </select>
  </label>
  <button class="btn" type="submit"><?= h(t('admin.orders.filter')) ?></button>
</form>

<?php if ($dayId > 0): ?>
  <h2><?= h(t('admin.orders.prep')) ?></h2>
  <?php if ($prep): ?>
    <ul class="day-list">
      <?php foreach ($prep as $p): ?>
        <li><?= h($p['product_name']) ?> × <?= h((string)$p['qty']) ?></li>
      <?php endforeach; ?>
    </ul>
  <?php else: ?>
    <p><?= h(t('admin.orders.no_prep')) ?></p>
  <?php endif; ?>
<?php endif; ?>

<h2><?= h(sprintf(t('admin.orders.count'), count($orders))) ?></h2>
<?php if ($orders): ?>
  <table class="cart-table">
    <thead>
      <tr>
        <th><?= h(t('admin.orders.code')) ?></th><th><?= h(t('admin.orders.pickup')) ?></th><th><?= h(t('admin.orders.time')) ?></th>
        <th><?= h(t('admin.orders.name')) ?></th><th><?= h(t('admin.orders.qty')) ?></th><th><?= h(t('admin.orders.total')) ?></th><th><?= h(t('admin.orders.status')) ?></th>
      </tr>
    </thead>
    <tbody>
      <?php foreach ($orders as $o): ?>
        <tr>
          <td><a href="order.php?id=<?= h((string)$o['id']) ?>"><?= h($o['order_code']) ?></a></td>
          <td><?= h(date('n/j', strtotime($o['open_date']))) ?></td>
          <td><?= h(date('G:i', strtotime($o['pickup_time']))) ?></td>
          <td><?= h($o['customer_name']) ?></td>
          <td><?= h((string)$o['total_items']) ?></td>
          <td><?= h(price((int)$o['total_price'])) ?></td>
          <td><span class="status status-<?= h($o['status']) ?>"><?= h($statuses[$o['status']]) ?></span></td>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
<?php else: ?>
  <p><?= h(t('admin.orders.none')) ?></p>
<?php endif; ?>

<?php require __DIR__ . '/../../includes/templates/footer.php'; ?>