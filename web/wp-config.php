<?php
/**
 * The base configuration for WordPress
 *
 * The wp-config.php creation script uses this file during the installation.
 * You don't have to use the web site, you can copy this file to "wp-config.php"
 * and fill in the values.
 *
 * This file contains the following configurations:
 *
 * * Database settings
 * * Secret keys
 * * Database table prefix
 * * Localized language
 * * ABSPATH
 *
 * @link https://wordpress.org/support/article/editing-wp-config-php/
 *
 * @package WordPress
 */

// ** Database settings - You can get this info from your web host ** //
/** The name of the database for WordPress */
define( 'DB_NAME', 'wordpress' );

/** Database username */
define( 'DB_USER', 'wpuser' );

/** Database password */
define( 'DB_PASSWORD', 'password' );

/** Database hostname */
define( 'DB_HOST', 'mariadb' );

/** Database charset to use in creating database tables. */
define( 'DB_CHARSET', 'utf8' );

/** The database collate type. Don't change this if in doubt. */
define( 'DB_COLLATE', '' );

/**#@+
 * Authentication unique keys and salts.
 *
 * Change these to different unique phrases! You can generate these using
 * the {@link https://api.wordpress.org/secret-key/1.1/salt/ WordPress.org secret-key service}.
 *
 * You can change these at any point in time to invalidate all existing cookies.
 * This will force all users to have to log in again.
 *
 * @since 2.6.0
 */
define( 'AUTH_KEY',          '5g!R/Bx(uYa2.C%l^{HxC%E4uguB>-53/j/V|Wo|*1c-tRnM%nUCs$#x:w5LR}|,' );
define( 'SECURE_AUTH_KEY',   'z? 4*Av>4K[mi4W SxNjZBg<buhA}h)mm|y?$Gby>PUhcFflW1&!Z*OwO6T.)8Y@' );
define( 'LOGGED_IN_KEY',     'aU7^)uTo[fa62gu|0LIrO _x*oQ0zM3Fw<OAB@7nP]Lo^coy%DIhko[8S$jNy,u{' );
define( 'NONCE_KEY',         'Y5lAh{6F9>yXZ[b%E8^ixB*HISy;Bwv~=7O{8yG_&Sb)UBE#m&PGK`c*J{}[9Rj7' );
define( 'AUTH_SALT',         'n0e)tO+^.fQpLVyOO5GV4lY#ER[IjxBP}j:nutQQ*G@Gheo4JSkO`E%I907[b:?L' );
define( 'SECURE_AUTH_SALT',  ':{|J.t;._C+*J$}xsF^tx]T}~yeu505/CA$}FP[zL-nLU~oljWn4>g/sedQ~].0>' );
define( 'LOGGED_IN_SALT',    'R&HR,,9SAzt;jeU(Hj*0rX~fzHz3uU>BTPCcre|kKi8~2esi1;tD(k>l2i#Td_Z+' );
define( 'NONCE_SALT',        'm?Tz]w|2,z%?Q-&k-.hR`?EGN>AvP667NeNw]:S@hvR%tq:kTM3=B=UVFMJr.%{m' );
define( 'WP_CACHE_KEY_SALT', '[+R2vED&tTn^Nv$gG>`ik6hg`GTq1OcW)^e+>a&Zq:<1R61rkG%%Gr-jsoibCoyG' );


/**#@-*/

/**
 * WordPress database table prefix.
 *
 * You can have multiple installations in one database if you give each
 * a unique prefix. Only numbers, letters, and underscores please!
 */
$table_prefix = 'wp_';


/* Add any custom values between this line and the "stop editing" line. */



/**
 * For developers: WordPress debugging mode.
 *
 * Change this to true to enable the display of notices during development.
 * It is strongly recommended that plugin and theme developers use WP_DEBUG
 * in their development environments.
 *
 * For information on other constants that can be used for debugging,
 * visit the documentation.
 *
 * @link https://wordpress.org/support/article/debugging-in-wordpress/
 */
if ( ! defined( 'WP_DEBUG' ) ) {
	define( 'WP_DEBUG', false );
}

/* That's all, stop editing! Happy publishing. */

/** Absolute path to the WordPress directory. */
if ( ! defined( 'ABSPATH' ) ) {
	define( 'ABSPATH', __DIR__ . '/' );
}

/** Sets up WordPress vars and included files. */
require_once ABSPATH . 'wp-settings.php';
