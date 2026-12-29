<?php
// Front controller: routes requests to their corresponding view or POST action.
require __DIR__ . '/app/bootstrap.php';
if ($_SERVER['REQUEST_METHOD']==='POST') { require __DIR__ . '/app/actions.php'; exit; }
$page=query_input('page') ?: 'menu';
$customerPages=['cart','orders'];
$adminPages=['admin','admin-menu','admin-categories','admin-orders'];
if (in_array($page,$customerPages,true)) require_customer();
if (in_array($page,$adminPages,true)) require_admin();
if ($page==='profile' && !user()) go('login');
if (in_array($page,['login','register','admin-login'],true) && user()) go(is_admin()?'admin':'menu');
$views=[
  'menu'=>'menu','cart'=>'cart','orders'=>'orders',
  'login'=>'auth','register'=>'auth','admin-login'=>'auth','profile'=>'profile',
  'admin'=>'admin-dashboard','admin-menu'=>'admin-menu','admin-categories'=>'admin-categories','admin-orders'=>'admin-orders'
];
$titles=[
  'menu'=>'Explore the menu','cart'=>'Your cart','orders'=>'My orders','login'=>'Customer sign in','register'=>'Create account',
  'admin-login'=>'Admin sign in','profile'=>'My profile','admin'=>'Dashboard','admin-menu'=>'Manage menu','admin-categories'=>'Categories','admin-orders'=>'Manage orders'
];
if (!isset($views[$page])) { http_response_code(404); $page='not-found'; $title='Page not found'; }
else $title=$titles[$page];
require __DIR__ . '/views/header.php';
$flash=take_flash();
if ($flash): ?>
  <div class="notice <?= e($flash['type']) ?>" role="status"><span><?= e($flash['message']) ?></span><button type="button" aria-label="Dismiss message" data-dismiss>×</button></div>
<?php endif;
require __DIR__ . '/views/' . ($views[$page]??'not-found') . '.php';
require __DIR__ . '/views/footer.php';
