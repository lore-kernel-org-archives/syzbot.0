Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798651868;
	b=v49ITehE8V/bGwHPKZTZ+GOpCOgWzo2T5qLAkSQ5TjxKCzeYGiIZ85WuLHXwQwIz6AFo
	 GPg1ub/rcNDSRLq9k4kDZRiHIK/YWwdmC7mMfOkQxg9SN/KdRnn2TpNb5dO+Jc5CAfz2M
	 6NK5lBXnwUY0Yoedv78uIjx8TcxwaKt/Z3/pwrUk++s88fDq0H1+lwr4DiUHEdRSUiyOe
	 QPVU8c6rWQVyeLK34NA1ls9ePOe50U6/gsVu2NgJzUmTcADursdtHIVBf9XF7yI/AS2cz
	 yszWWSNtAbXo9D66U+7kpRrJWbqiwlEsEkgGa7e3OagMFgT9HW63OXJFHJWq0Kdd3Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xV9Ze1kpqy6h9eBTQhf3svmY6sKvxvMg2PLJ1zHq7Wg=;
	b=WzXHR04OlHrPJE9jYQKGzu56wTZ1v4kPdVhP/jiUq9UZOUADV5nC80YHMr1H0qT9M7Hg
	 S6NQ9ZPUUvqgOp/x/cfrxb9ehAOzQxAleX9FmsFZBhkSpG7cf5OOLdfttkPKkFRKeDTuN
	 xk8m4yC+4cvKgnw61ogudDXYOqdq/yDWwwxcYAHzsEy9q01r8425geCnXctfAd897xD47
	 ZL3ngfFI4oXpElwe5uc4AyZRO6MaQDDDDpV9F1btzautEtupz3c6cE4lIFP+9Pluxe5z4
	 eOxX2ZJUhjfT8C/zWBghrma0NDac2+yQfNcKuX0Bg2e0CRH4DmdQ7SL73mXUUEdT/sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="o/TEg55H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312F6606A31F
	for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 17:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 312F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o/TEg55H
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6b1afdf5196so2800291eaf.2
        for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 09:31:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798651867; cv=none;
        d=google.com; s=arc-20260327;
        b=p2sxmTy6lPiB3x5BdsDRGhdfx7Zar3rbbu4e7gOWM/lZniDHqnY7qaFgwhTJePQPio
         ZSuLk5PeL40fs968n4J6V9sN7nwe77+fnBXXDYbrPUXcceOtJkQWPM4DE6X2dtzbJKPx
         Bft9USuHHUs1jw1DnlfptfTqHIHE9HHUtL0uJqK/PHP5dMMmyRbHaf40J+z8BXjSwaFu
         t3MBFyltrenrgwExK0qiKCjpMdslxSfA7JLhTMQqjqFwanqD7OaRSZc7G0Pe+Rn4P3JV
         Ms+5xUpDlxDHssmxxy95fLlBHlUs+YnfUKtk9iXlwk3Xi7Sq1edSHiVYXerPCnObvutF
         5y/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xV9Ze1kpqy6h9eBTQhf3svmY6sKvxvMg2PLJ1zHq7Wg=;
        fh=mU2PxkGkZmRd4eyLRcUaRq7/d/d2eS9E/xmRfX63290=;
        b=RKkVshY3p9p2aRlZoGI62EbGXY0pfN/uVODnOAEITn4h5F28IaPyUqSP2Upp5gcGsy
         8VAIEmEY1Aclyflr0U8WqYBJVl+FromFbDAtzN6/0LOQVd9pmgkQYObBJ1mgvlAeXIj5
         +Uxgopv4JBCNh3t/vSrnqFhAQnkpFE4WRhhOHLNBpqv98LlxVij38uLuy8c+1nOBbJX5
         6Cf0rpBswwRLqXVACXSlfx3trIimCg6kq5zKLW1fMXry1V3ekVSehgkxJiGXYqibtMAn
         AWu+pqxUpF2oIMBkP01/KVHG4ys+jUmNQa8r57bnOniUHbJx5tvBBwqHRqKTE5H7Qp/0
         DbWQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798651867; x=1799256667; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xV9Ze1kpqy6h9eBTQhf3svmY6sKvxvMg2PLJ1zHq7Wg=;
        b=o/TEg55H+dn0APpXJwL9Wb6MQw3mWx/fRXh3HaMB9qjvjsjSM1yw1hRIRXlrDc5Z2N
         9Do5dc03e9qpZmBLeiYWqrzMXberi32++lYff+ZU6cPRV0Gm+vTkNRJl4OiZZmpgcbDA
         Z7n3e6Cignz5qnwwLjkBzgeiO4jvs0wf8ZeyRYIjtMyz6iahWL+nnUZiyO0ksbOyMzTN
         syHMHYKl1JGIVC/ZoSa0wAL6SZJaVUJIGc+TOnQW3Z+LAwVnbT2kF5lyJaEw3MbOrz/t
         bryEBQiZlyXm1JyujHSm/G8YSZmYA9eubUY2JX3FFiaPh6VafqYhU4pa4Ygmmzg0hxYv
         Qplg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651867; x=1799256667;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xV9Ze1kpqy6h9eBTQhf3svmY6sKvxvMg2PLJ1zHq7Wg=;
        b=bfy9hFL/FpMyUrmSnnMGL7aIegQyzYbnKK6pbEW9tocBHBVsIpVvlMTHQS28yM40/y
         MMbxHsPs6WNvlS3MteitVYsQIWIlBB7QEBaKSXKQ37de5SxhhmvJGXV8HG4LRadfTQfM
         xB/i+B6Ihs6V6c9PN6uMmbIwqTey24hdRdASuaW77TDpm03NabEir36aM3j5P2QUHzcM
         TSicoqDU280fD0a8TzUBrHb49TsGYsIVB/sm14pryPb8BtFQoZS7P1+x9FgKHPFtiE0p
         oIoRbh9VlSDhnp1bPjJPSzoBZDcPQRemV2j5rwa8sasVlTZOUx1q8qrLHQd2jLoL4HwX
         TqCQ==
X-Forwarded-Encrypted: i=1; AL+hErEGPfWL/NVKq4LBR0arnkH71sgTZsJHWH/qAPO6T4J4iJA/F2yeSBIW+TebmjvNaJ2t/8Mq/Dg=@lists.linux.dev
X-Gm-Message-State: AB4q+uHupdT520JDO9QLwqxlG3Wybv+s3wa5nYKwS/rwAHFkzwhBmrTp
	/q0BNB0yn78TTmMLV321DHPbmMSx70raGSJmu3iw37say0xKu2yVHSncnd/z6A2D3cvnrAPGA86
	Kp4LS2ankCgO3aJfgi3VDrx+q+UiVr4iiTUbFUzkp
X-Gm-Gg: AZFdTZe9/qxK/N6bn7s90rx1XRDDAA/HJkKqI9cciSmA/m6fIWJRtOyA5EO93IQxfEm
	7CTJaoMScO5HKC7MlIlfgSdxSy8RQK2andnN7oL+zR/vsiXyJ4/ZW5z30levnYE/FtlgDtB6MVJ
	ffAAWqGTjnkkmwr8Qr128X35POhqOfSDNWQmjCBH+icHw1ORgfUB5fiY1XPcMY+wWodL6zoG+/6
	KqoVlpsDvvXIhUtFUdUYBZbTDImjyv+NL9TgdbS9IfOKBfNaqG8Cxas8ZANGbwWBy20bis2FEpg
	FmKG+AqBWwOzvOofBmdEk7RFs8fRrmHOO4hxs+paj2kP29nn7lySocpImWjBf+0rPmQ7cW3LfTw
	0qYoKpFa8Acd83VUN67w80Ef8C8MKKCcVjxnkLNW+EN5262d5/kJo6b8MbEoCn+JTOxm5qrJSCQ
	MmN64n/3xgJWutdBIhHz82fdNRPfE8g+n+heYVmF4oDQR6MJ5SrdH4vPYdhD+gMeUL7wKMLxyyQ
	g==
X-Received: by 2002:a05:6820:8587:20b0:72f:5928:e30a with SMTP id
 006d021491bc7-73ac8ee7d06mr14033429eaf.89.1798651866278; Wed, 30 Dec 2026
 09:31:06 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <05453609-39ba-4f17-b2e3-9a8da9b08803@mail.kernel.org>
In-Reply-To: <05453609-39ba-4f17-b2e3-9a8da9b08803@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Wed, 30 Dec 2026 18:30:54 +0100
X-Gm-Features: Aa3M54qhoKwlHn-5imT6Y2IgaUDqyXZfiR_3M56K2-O7Hh6v7QNawGJqG0eu8X8
Message-ID: <CANp29Y5wOtUCBO9EiAtv5wogQaYyZ3fQyBsad9iwhzVGaRF7Uw@mail.gmail.com>
Subject: Re: [PATCH RFC] USB: serial: fix tty_port use-after-free on open
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz reject

On Tue, Dec 29, 2026 at 1:52=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> Since commit 79ef51894a8d ("USB: serial: use tty_port_register_device()")=
,
> serial_install() calls tty_standard_install() instead of
> tty_port_install(), leaving tty->port NULL so tty_init_dev() falls back t=
o
> driver->ports[idx]. That slot is populated by tty_port_register_device() =
in
> usb_serial_device_probe(), but tty_unregister_device() in
> usb_serial_device_remove() does not clear it, so once destroy_serial()
> frees the disconnected port, usb_serial_tty_driver->ports[minor] points t=
o
> freed memory. On a subsequent probe reusing that minor, allocate_minors()
> publishes the new port in serial_minors before device_add() runs
> usb_serial_device_probe() and updates driver->ports[minor]. A concurrent
> open (or an open after port probe or device_add() fails) can have
> serial_install() succeed with the new port from serial_minors while
> tty_init_dev() falls back to the freed old tty_port and writes
> tty->port->itty, causing a KASAN slab-use-after-free in tty_init_dev().
>
> Switch serial_install() back to tty_port_install() so tty->port and its
> flip workqueue are always bound directly to the refcount-pinned port
> returned by usb_serial_port_get_by_minor(), and stop populating
> usb_serial_tty_driver->ports[] by using tty_register_device() and
> tty_unregister_device() via new usb_serial_port_register_tty() and
> usb_serial_port_unregister_tty() helpers. To avoid exposing unprobed or
> failed ports through serial_minors, allocate_minors() now reserves minor
> IDs with NULL entries, and usb_serial_port_get_by_minor() requires both
> !serial->disconnected and a new port->registered flag in struct
> usb_serial_port under serial->disc_mutex.
>
> usb_serial_port_register_tty() publishes the port into serial_minors unde=
r
> table_lock and serial->disc_mutex, drops table_lock, and holds
> serial->disc_mutex across tty_register_device() while port->registered
> remains false. On success it sets port->registered to true before
> unlocking; on failure it unlocks serial->disc_mutex and restores the
> serial_minors slot to NULL under table_lock.
> usb_serial_port_unregister_tty() clears port->registered and resets the
> slot to NULL under both locks before calling tty_unregister_device().
> Keeping port->registered false across tty_register_device() prevents
> usb_serial_port_get_by_minor() callers (serial_install(),
> serial_proc_show(), and usb_console_setup()) from using an unregistered o=
r
> failed port, and serializes serial_install() against the
> TTY_DRIVER_RESET_SAVED_TERMIOS reset in tty_register_device_attr(), while
> preserving the existing table_lock to serial->disc_mutex lock order.
>
> Fixes: 79ef51894a8d ("USB: serial: use tty_port_register_device()")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot
> Reported-by: syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D0888f44b321fa5de2e05
> Link: https://syzkaller.appspot.com/ai_job?id=3Ddca8f6cd-b3b5-412a-a76f-d=
2a230d140c5
> To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
> To: "Johan Hovold" <johan@kernel.org>
> To: <linux-usb@vger.kernel.org>
>
> ---
> diff --git a/drivers/usb/serial/bus.c b/drivers/usb/serial/bus.c
> index ea1fe5d1e..e1a976abf 100644
> --- a/drivers/usb/serial/bus.c
> +++ b/drivers/usb/serial/bus.c
> @@ -50,8 +50,7 @@ static int usb_serial_device_probe(struct device *dev)
>         }
>
>         minor =3D port->minor;
> -       tty_dev =3D tty_port_register_device(&port->port, usb_serial_tty_=
driver,
> -                                          minor, dev);
> +       tty_dev =3D usb_serial_port_register_tty(port);
>         if (IS_ERR(tty_dev)) {
>                 retval =3D PTR_ERR(tty_dev);
>                 goto err_port_remove;
> @@ -90,7 +89,7 @@ static void usb_serial_device_remove(struct device *dev=
)
>         autopm_err =3D usb_autopm_get_interface(port->serial->interface);
>
>         minor =3D port->minor;
> -       tty_unregister_device(usb_serial_tty_driver, minor);
> +       usb_serial_port_unregister_tty(port);
>
>         driver =3D port->serial->type;
>         if (driver->port_remove)
> diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-ser=
ial.c
> index 4a19621f0..4597351af 100644
> --- a/drivers/usb/serial/usb-serial.c
> +++ b/drivers/usb/serial/usb-serial.c
> @@ -51,9 +51,9 @@ static DEFINE_MUTEX(table_lock);
>  static LIST_HEAD(usb_serial_driver_list);
>
>  /*
> - * Look up the serial port structure.  If it is found and it hasn't been
> - * disconnected, return with the parent usb_serial structure's disc_mute=
x held
> - * and its refcount incremented.  Otherwise return NULL.
> + * Look up the serial port structure.  If it is found, registered, and h=
asn't
> + * been disconnected, return with the parent usb_serial structure's disc=
_mutex
> + * held and its refcount incremented.  Otherwise return NULL.
>   */
>  struct usb_serial_port *usb_serial_port_get_by_minor(unsigned minor)
>  {
> @@ -67,7 +67,7 @@ struct usb_serial_port *usb_serial_port_get_by_minor(un=
signed minor)
>
>         serial =3D port->serial;
>         mutex_lock(&serial->disc_mutex);
> -       if (serial->disconnected) {
> +       if (serial->disconnected || !port->registered) {
>                 mutex_unlock(&serial->disc_mutex);
>                 port =3D NULL;
>         } else {
> @@ -89,7 +89,7 @@ static int allocate_minors(struct usb_serial *serial, i=
nt num_ports)
>         mutex_lock(&table_lock);
>         for (i =3D 0; i < num_ports; ++i) {
>                 port =3D serial->port[i];
> -               minor =3D idr_alloc(&serial_minors, port, 0,
> +               minor =3D idr_alloc(&serial_minors, NULL, 0,
>                                         USB_SERIAL_TTY_MINORS, GFP_KERNEL=
);
>                 if (minor < 0)
>                         goto error;
> @@ -118,6 +118,47 @@ static void release_minors(struct usb_serial *serial=
)
>         serial->minors_reserved =3D 0;
>  }
>
> +struct device *usb_serial_port_register_tty(struct usb_serial_port *port=
)
> +{
> +       struct usb_serial *serial =3D port->serial;
> +       unsigned int minor =3D port->minor;
> +       struct device *tty_dev;
> +
> +       mutex_lock(&table_lock);
> +       mutex_lock(&serial->disc_mutex);
> +       idr_replace(&serial_minors, port, minor);
> +       mutex_unlock(&table_lock);
> +
> +       tty_dev =3D tty_register_device(usb_serial_tty_driver, minor, &po=
rt->dev);
> +       if (IS_ERR(tty_dev)) {
> +               mutex_unlock(&serial->disc_mutex);
> +               mutex_lock(&table_lock);
> +               idr_replace(&serial_minors, NULL, minor);
> +               mutex_unlock(&table_lock);
> +               return tty_dev;
> +       }
> +
> +       port->registered =3D true;
> +       mutex_unlock(&serial->disc_mutex);
> +
> +       return tty_dev;
> +}
> +
> +void usb_serial_port_unregister_tty(struct usb_serial_port *port)
> +{
> +       struct usb_serial *serial =3D port->serial;
> +       unsigned int minor =3D port->minor;
> +
> +       mutex_lock(&table_lock);
> +       mutex_lock(&serial->disc_mutex);
> +       port->registered =3D false;
> +       idr_replace(&serial_minors, NULL, minor);
> +       mutex_unlock(&serial->disc_mutex);
> +       mutex_unlock(&table_lock);
> +
> +       tty_unregister_device(usb_serial_tty_driver, minor);
> +}
> +
>  int usb_serial_claim_interface(struct usb_serial *serial, struct usb_int=
erface *intf)
>  {
>         struct usb_driver *driver =3D serial->type->usb_driver;
> @@ -226,7 +267,7 @@ static int serial_install(struct tty_driver *driver, =
struct tty_struct *tty)
>
>         init_termios =3D (driver->termios[idx] =3D=3D NULL);
>
> -       retval =3D tty_standard_install(driver, tty);
> +       retval =3D tty_port_install(&port->port, driver, tty);
>         if (retval)
>                 goto err_put_module;
>
> diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
> index 5866f19d3..496313ada 100644
> --- a/include/linux/usb/serial.h
> +++ b/include/linux/usb/serial.h
> @@ -29,6 +29,7 @@
>   * @lock: spinlock to grab when updating portions of this structure.
>   * @minor: the minor number of the port
>   * @port_number: the struct usb_serial port number of this port (starts =
at 0)
> + * @registered: true when the tty device is registered
>   * @interrupt_in_buffer: pointer to the interrupt in buffer for this por=
t.
>   * @interrupt_in_urb: pointer to the interrupt in struct urb for this po=
rt.
>   * @interrupt_in_endpointAddress: endpoint address for the interrupt in =
pipe
> @@ -70,6 +71,7 @@ struct usb_serial_port {
>         spinlock_t              lock;
>         u32                     minor;
>         u8                      port_number;
> +       bool                    registered;
>
>         unsigned char           *interrupt_in_buffer;
>         struct urb              *interrupt_in_urb;
> @@ -344,6 +346,8 @@ static inline void usb_serial_console_disconnect(stru=
ct usb_serial *serial) {}
>
>  /* Functions needed by other parts of the usbserial core */
>  struct usb_serial_port *usb_serial_port_get_by_minor(unsigned int minor)=
;
> +struct device *usb_serial_port_register_tty(struct usb_serial_port *port=
);
> +void usb_serial_port_unregister_tty(struct usb_serial_port *port);
>  void usb_serial_put(struct usb_serial *serial);
>
>  int usb_serial_claim_interface(struct usb_serial *serial, struct usb_int=
erface *intf);
>
>
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> --
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' t=
o undo).
>
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/05453609-39ba-4f17-b2e3-9a8da9b08803%40mail.kernel.org=
.
