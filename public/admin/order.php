<?php
require_once __DIR__ . '/../../includes/init.php';
require_admin();

$statuses = [
    'received'  => t('admin.status.received'),
    'ready'     => t('admin.status.ready'),
    'picked_up' => t('admin.status.picked_up'),
    'cancelled' => t('admin.status.cancelled'),
];

$id = (int)($_GET['id'] ?? 0);

// change the status
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $new = $_POST['status'] ?? '';
    if (isset($statuses[$new])) {
        $stmt = db()->prepare('UPDATE orders SET status = ? WHERE id = ?');
        $stmt->execute([$new, $id]);
        $_SESSION['flash'] = sprintf(t('admin.order.changed'), $statuses[$new]);
    }
    header('Location: order.php?id=' . $id);
    exit;
}

// the order
$stmt = db()->prepare(
    "SELECT o.*, od.open_date
     FROM orders o
     JOIN open_days od ON od.id = o.open_day_id
     WHERE o.id = ?"
);
$stmt->execute([$id]);
$order = $stmt->fetch();

if (!$order) {
    http_response_code(404);
    exit(t('admin.order.notfound'));
}

$stmt = db()->prepare('SELECT * FROM order_items WHERE order_id = ?');
$stmt->execute([$id]);
$items = $stmt->fetchAll();

$flash = $_SESSION['flash'] ?? '';
unset($_SESSION['flash']);

$pageTitle = $order['order_code'] . t('admin.title_suffix');
require __DIR__ . '/../../includes/templates/header.php';
?>
<p><a href="index.php"><?= h(t('admin.order.back')) ?></a></p>

<h1><?= h($order['order_code']) ?></h1>

<?php if ($flash): ?>
  <p class="flash"><?= h($flash) ?></p>
<?php endif; ?>

<p>
  <?= h(t('admin.order.now')) ?>
  <span class="status status-<?= h($order['status']) ?>"><?= h($statuses[$order['status']]) ?></span>
</p>

<form class="status-buttons" method="post" action="order.php?id=<?= h((string)$order['id']) ?>">
  <?= csrf_field() ?>
  <?php foreach ($statuses as $key => $label): ?>
    <?php if ($key !== $order['status']): ?>
      <button type="submit" name="status" value="<?= h($key) ?>"><?= h(sprintf(t('admin.order.set'), $label)) ?></button>
    <?php endif; ?>
  <?php endforeach; ?>
</form>

<dl class="confirm-list">
  <dt><?= h(t('admin.orders.pickup')) ?></dt> <dd><?= h(format_date($order['open_date'])) ?></dd>
  <dt><?= h(t('admin.order.time')) ?></dt> <dd><?= h(date('G:i', strtotime($order['pickup_time']))) ?></dd>
  <dt><?= h(t('admin.orders.name')) ?></dt> <dd><?= h($order['customer_name']) ?></dd>
  <dt><?= h(t('admin.order.phone')) ?></dt> <dd><?= h($order['phone']) ?></dd>
  <dt><?= h(t('admin.order.email')) ?></dt> <dd><?= h($order['email']) ?></dd>
  <dt><?= h(t('admin.order.note')) ?></dt> <dd><?= $order['note'] === null ? h(t('admin.order.none')) : nl2br(h($order['note'])) ?></dd>
  <dt><?= h(t('admin.order.created')) ?></dt> <dd><?= h(format_date($order['created_at']) . ' ' . date('G:i', strtotime($order['created_at']))) ?></dd>
</dl>

<table class="cart-table">
  <thead>
    <tr><th><?= h(t('admin.order.bagel')) ?></th><th><?= h(t('admin.order.price')) ?></th><th><?= h(t('admin.orders.qty')) ?></th><th><?= h(t('admin.order.subtotal')) ?></th></tr>
  </thead>
  <tbody>
    <?php foreach ($items as $it): ?>
      <tr>
        <td><?= h($it['product_name']) ?></td>
        <td><?= h(price((int)$it['unit_price'])) ?></td>
        <td><?= h((string)$it['quantity']) ?></td>
        <td><?= h(price($it['unit_price'] * $it['quantity'])) ?></td>
      </tr>
    <?php endforeach; ?>
  </tbody>
</table>
<p class="cart-total"><?= h(sprintf(t('admin.order.sum'), $order['total_items'])) ?>　<strong><?= h(price((int)$order['total_price'])) ?></strong></p>

<?php require __DIR__ . '/../../includes/templates/footer.php'; ?>