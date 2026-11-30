<?php
require_once __DIR__ . '/../../includes/init.php';
require_admin();

// sold out on/off, hide or show again
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $id     = (int)($_GET['id'] ?? 0);
    $action = $_POST['action'] ?? '';

    $sql = [
        'sold_out' => 'UPDATE products SET is_sold_out = 1 WHERE id = ?',
        'in_stock' => 'UPDATE products SET is_sold_out = 0 WHERE id = ?',
        'hide'     => 'UPDATE products SET is_active = 0 WHERE id = ?',
        'show'     => 'UPDATE products SET is_active = 1 WHERE id = ?',
    ];
    if (isset($sql[$action])) {
        $stmt = db()->prepare($sql[$action]);
        $stmt->execute([$id]);
        $_SESSION['flash'] = t('admin.changed');
    }
    header('Location: products.php');
    exit;
}

// all bagels, hidden ones at the bottom
$products = db()->query(
    'SELECT p.id, p.name_ja, p.name_en, p.price, p.image_path, p.is_sold_out, p.is_active,
            c.name_ja AS category_ja, c.name_en AS category_en
     FROM products p
     JOIN categories c ON c.id = p.category_id
     ORDER BY p.is_active DESC, c.sort_order, p.id'
)->fetchAll();

$flash = $_SESSION['flash'] ?? '';
unset($_SESSION['flash']);

$pageTitle = t('admin.products.title') . t('admin.title_suffix');
require __DIR__ . '/../../includes/templates/header.php';
?>
<div class="admin-bar">
  <h1><?= h(t('admin.products.title')) ?></h1>
  <a class="btn" href="product_edit.php"><?= h(t('admin.products.new')) ?></a>
</div>

<?php if ($flash): ?>
  <p class="flash"><?= h($flash) ?></p>
<?php endif; ?>

<table class="cart-table">
  <thead>
    <tr>
      <th><?= h(t('admin.products.photo')) ?></th><th><?= h(t('admin.col.name')) ?></th><th><?= h(t('admin.products.type')) ?></th>
      <th><?= h(t('admin.products.price')) ?></th><th><?= h(t('admin.products.state')) ?></th><th></th>
    </tr>
  </thead>
  <tbody>
    <?php foreach ($products as $p): ?>
      <tr class="<?= $p['is_active'] ? '' : 'is-hidden' ?>">
        <td>
          <?php if ($p['image_path']): ?>
            <img class="thumb" src="<?= h(url($p['image_path'])) ?>" alt="">
          <?php endif; ?>
        </td>
        <td><a href="product_edit.php?id=<?= h((string)$p['id']) ?>"><?= h(localized($p, 'name')) ?></a></td>
        <td><?= h(localized($p, 'category')) ?></td>
        <td><?= h(price((int)$p['price'])) ?></td>
        <td>
          <?php if (!$p['is_active']): ?>
            <?= h(t('admin.products.hidden')) ?>
          <?php elseif ($p['is_sold_out']): ?>
            <span class="status status-cancelled"><?= h(t('admin.products.soldout')) ?></span>
          <?php else: ?>
            <?= h(t('admin.products.on_sale')) ?>
          <?php endif; ?>
        </td>
        <td>
          <form class="row-buttons" method="post" action="products.php?id=<?= h((string)$p['id']) ?>">
            <?= csrf_field() ?>
            <?php if ($p['is_active']): ?>
              <?php if ($p['is_sold_out']): ?>
                <button type="submit" name="action" value="in_stock"><?= h(t('admin.products.in_stock')) ?></button>
              <?php else: ?>
                <button type="submit" name="action" value="sold_out"><?= h(t('admin.products.sold_out')) ?></button>
              <?php endif; ?>
              <button type="submit" name="action" value="hide"><?= h(t('admin.products.hide')) ?></button>
            <?php else: ?>
              <button type="submit" name="action" value="show"><?= h(t('admin.products.show')) ?></button>
            <?php endif; ?>
          </form>
        </td>
      </tr>
    <?php endforeach; ?>
  </tbody>
</table>

<?php require __DIR__ . '/../../includes/templates/footer.php'; ?>
