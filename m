Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798373533;
	b=wSAXDbkQNNWcDEsZ7KTLOApzRIs6jDziYDFdjy4yPizx2us5ukL/QxpLfHyQDBE4kxA5
	 m0vjegoB8pZmbPflndBbMTxu5alWA5rSnFaN4Rr7QYSKFNEEFRSIRFhjVwzzOjieJG/HD
	 rh+BcR0DA3szNnLDFYPhZcLTnCTgI9J4B1WmeN1PrLjuu09MlZhYfVs+xZ+7av3HNnTXq
	 jlKMAn4QrUy9Yl/sV1/q6G1Ri3QSFnLY/+RveCGt2vBYC6wsfV0l73Gk0lUJbnuub/8Ca
	 DWVRgpb0JqYbkt5E54JmG8ua93+5CPcbonxNFjmCrB4WlrQPEYdBdRVm3Xwm+7Lu3tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KIUH+tKbke+Y/JILi7SazOQk1gSSVDe6d0zNMMU8yrU=;
	b=D7hXmZeFL+OgjdehiafjmOlOF9pebk4yjzkrbUQF8X3fjbWi+cRw5gVhyV2GuemMXL+/
	 PFMH6YYXWK/FNd67x18O3Wjcv76jVs6Uxe0NhCQW+1GLXFrw3rkHykVlrZhfSDrOFOKpC
	 FNoUXtUPbm0840l6RHoMOi4qiZGTBmllYLfhjdrD1ngp/U2VHwkAyW4m0GNWHpqbVmII+
	 ucfni1jIwAj5i/eemjnbl17A5HS6sRnt370lOddpVEvbdKUL852T5J3ooM5ZcxaKxbUiw
	 QpynalWl80Q8g5nL3JlesD6HwW0A5UVvIdRHpCj5bI1H2KGfqXboUMqoLbHn/XwmXPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AyDERBib;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206A8606A31A
	for <syzbot@lists.linux.dev>; Sun, 27 Dec 2026 12:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 206A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AyDERBib
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71d6627acb3so2719207eaf.0
        for <syzbot@lists.linux.dev>; Sun, 27 Dec 2026 04:12:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798373532; cv=none;
        d=google.com; s=arc-20260327;
        b=cxv/aOVOyJjdWtl9czg8KjnxFQ0E8IWay3G8lnsSorQcbp9ZVHctuigHWQTEga0d+T
         mQ5Yx247YjgcWH1H7RDruTQw3ewWC8TMfe+i6DzHCZo0xqbp+TpKHXnZTWAJ0h2BXWoA
         2KQnd1wAyNSf0OYUeri/4BNQUp/xCvARtI8Q1K/tYA5j+In3yQoH68rV4cDQ8GIGRwle
         kvLZ1LCb5Z5gkpsgcijOe92IJvTCXJBGdgEJoswq5d49R2k78OpU4Gf9VifPQd2mTwR5
         YlfvkN9qAPJsYFBiazfDAgxIK2gQX7WdGTBxh2v5WEY7bQlOi+lqFMR68LIP8q+0Nx1q
         pd9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KIUH+tKbke+Y/JILi7SazOQk1gSSVDe6d0zNMMU8yrU=;
        fh=kZCUkwaYbEz9He7dEX87jYKnNFniA75wrHIhmm/HuDU=;
        b=sjEs1DjrdIax+tnOjJb/mL45B7O4P06nEQQLkVnr1gUaTPIESut1MTOvrMBxzGUPfV
         RoH6It8Nq0JdveO9CJWQRmVRBkEzyQ+c7VqMOEwFOWmmcKQla0G0AzBZ9hjH7CtU5rcC
         Aid1EfTfxY5Y/nCARTZd/RUo1W+pZ50KG7s8Q3+Jhc+3FYCHVw6mHRd/Qw4seI3w+dAj
         nJgzcyc3D4GLqCarinqOLIL4R88D50MvgZkzuwHCuWgITkmvx1QGAh5dXxOQpCyj4ixm
         DxYjBB4avL7Kx8yUgUrsNXXatd9X55kle+19JHavzfDMTe1yn+vzgyhe8ZFZbFU/PZjq
         NYaw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798373532; x=1798978332; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KIUH+tKbke+Y/JILi7SazOQk1gSSVDe6d0zNMMU8yrU=;
        b=AyDERBibpBcfzXufELhhOlocQeGnjj9gZZ42ghVOlZnEGf1ibeFagO0m1QG9hjq1jn
         6N+LZWKDa0oswCJpt6KqwBEXW1RyvWHb9+9PRX4bSkbe5TRURczHrms+YOMEbD2Uahih
         YSkhRZS0A9UgJKT9MdqPyueuOYANl3Vs/jeNapbPkSbC9RDAz2mpooto0FUZV+0R+U53
         Tzi+u7JQlc5oI1nAYDFDG1KPSwtO9CVQ8snTB4/TBnXcOO5jhp2Wrd29zS0V50lEEzlL
         4TM/x2qmMzSwJsbV7qJY0R9H935a9Pw4l62VK2EX6YuqXS4Qihqsn4ifUNR1+torSg60
         XPrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373532; x=1798978332;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KIUH+tKbke+Y/JILi7SazOQk1gSSVDe6d0zNMMU8yrU=;
        b=nkXoLicL80tXbs/FlpuRwGbPdqzgYmsUSjmYSaI+gnlTVWwhikZv+R/DfkyMb2GFtP
         payWrp3SBvMDRoj5fAQ4RpJ2I7ASXSZtLsoTLX90+QffobSE/x57tZsfD++Y4JXiySi+
         Gji087ErnAX0puFMUpxJERPKxarwPthkIc1YGfQaiESKzuMCQ2CgBWHljh10vqJDKyTK
         opmWJuCgn0aN8grh+0BWogvde3u2KgDkzYgGNxIGNC2odYl+Xa/BXVfdFET12a8L/lmp
         bpOgoxtS3mhcv3pfkILSVq56fYYuDkzzB80DWgw6jXNRUPra5J++k2QwK8/zqrSPUpt9
         ThPw==
X-Forwarded-Encrypted: i=1; AL+hErFMtGMYN2cLC0p0XQC3knN25CMuGIB8NmX4HZu6dZUofEvhfrS3R+MtqCOIIG9QzYB/W/uSIKg=@lists.linux.dev
X-Gm-Message-State: AB4q+uH3H0vALW90xHZByZrE+gSB8NpLMYAfZDEuyOnqiZXWc0gnPI0S
	eU5TKch57Bfcr/uGn7jAJqL6yh9NH3t++sUYrWSUYe8249rz/HMws7Tajyp2p0LjAkEyMtxuSLW
	AdwOY7jVPF1PsQEoWPF5NRbao2m4+SVeNwU3nWl9y
X-Gm-Gg: AZFdTZdoutyFPRETs4I0/73quyBakYhO2/a3It+oTn0kBqMm/YxMBvpPWWztnK6Ueyd
	2gKoiUQ3Nu0QYhczWTvPZDyNPBybQzxegthGuv0xqE/OUoZp5J9YnJYgT2TvBlpuVPYrohP8YRm
	saz/ctsfh/OSWP/PILXbE0YkuvxhEtPRNTCPhhX174tBJTK8hEOnrrnx1XWaOKFNEz1c7Y8XU+x
	HhrxFjq3zQKAZWjc4k6G9uk3NweBBtsMT+LMNmbKMuCa/8GzsJJb1GNg28t5xZr3MGs1FZuO1rx
	gUIxtKF0Npw5c0AlVEK/eHedH8F0oIjQkhSvVnDuiCFl583uHv/IZqmn4DDLVLb/wY4slQzmpRE
	5yqZr60LluypBiXsn1DaTjSC70VkHeqUx5sPXlbFVhwPTBAkpfxCt1OoLMynocYDLRX7v7HuPYk
	+A/7TFasO+fKswkJFBQ7wM5D/OTEiHbg/Y9gEMAOk50CbX7aJrG/buudb9gPt9RjSwdSSO
X-Received: by 2002:a05:6820:83d6:10b0:715:10ef:5792 with SMTP id
 006d021491bc7-73ac40f89eamr9197311eaf.14.1798373531404; Sun, 27 Dec 2026
 04:12:11 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <93f47100-892a-4cc2-ba5f-8c10e26dbf08@mail.kernel.org>
In-Reply-To: <93f47100-892a-4cc2-ba5f-8c10e26dbf08@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Sun, 27 Dec 2026 13:12:00 +0100
X-Gm-Features: Aa3M54otnJW-lU0iMSIwXuXH-DWDZZnYx2xPgUwIHImYyKCF7kTpNMF356G4t2o
Message-ID: <CANp29Y6DDA8DnDM-eE7E+MXtvBfWYjDJLMNAMR51GmQo8u9iaA@mail.gmail.com>
Subject: Re: [PATCH RFC] USB: serial: kobil_sct: fix submitting active
 interrupt-out URB
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz reject

On Sun, Dec 27, 2026 at 4:14=E2=80=AFAM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> kobil_write() submits the single pre-allocated port->interrupt_out_urb
> without tracking whether it is still in flight or holding a lock, and
> kobil_write_int_callback() is empty. It also sleeps with msleep(24) betwe=
en
> chunks of a multi-packet APDU and calls usb_kill_urb() on
> port->interrupt_in_urb for half-duplex devices, violating the non-sleepin=
g,
> potentially concurrent tty_operations::write contract. If a previous writ=
e
> URB has not completed before the next write() call or loop iteration,
> kobil_write() modifies the active transfer buffer and calls
> usb_submit_urb() on an already active URB, triggering a warning ("URB ...
> submitted while active") in usb_submit_urb() and returning -EBUSY, which =
is
> ignored. In addition, a zero wMaxPacketSize on the interrupt-out endpoint
> causes kobil_write() to loop forever attempting to submit zero-length
> chunks.
>
> Convert the driver to spinlock-protected, callback-driven asynchronous
> transfers. Add a spinlock and is_open, reading, and writing flags to stru=
ct
> kobil_private, require an interrupt-in endpoint via .num_interrupt_in =3D=
 1,
> and reject ports with a zero interrupt_out_size in kobil_port_probe() wit=
h
> -EINVAL. Serialize URB state transitions and usb_submit_urb(...,
> GFP_ATOMIC) calls under priv->lock, while dropping the lock before
> usb_unlink_urb(), usb_kill_urb(), tty_flip_buffer_push(), and
> usb_serial_port_softint().
>
> Remove the blocking loop, msleep(24), and usb_kill_urb() from
> kobil_write(). Return 0 immediately when the port is closed or a write is
> already in progress, clamp copied data to the remaining buffer space, and
> on half-duplex adapters (Adapter B and Adapter K) asynchronously unlink a=
n
> active interrupt-in URB instead of submitting the write immediately. Driv=
e
> subsequent chunks from kobil_write_int_callback(), hand off from
> kobil_read_int_callback() once an unlinked read completes, restart readin=
g
> on half-duplex devices when a write finishes or fails (unless shutting
> down), and call usb_serial_port_softint() to wake writers when a write
> completes or aborts.
>
> Also return negative write submission errors from kobil_write() instead o=
f
> ignoring them, update kobil_write_room() to report 0 while closed or
> writing and the remaining buffer space otherwise, and implement
> kobil_chars_in_buffer() to report only bytes belonging to an active write
> so idle partial APDUs do not stall closing. Reset and tear down state
> safely across kobil_open() and kobil_close() by clearing is_open and
> writing before killing both URBs.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot
> Reported-by: syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D2f8a2038faa905b92ff6
> Link: https://syzkaller.appspot.com/ai_job?id=3Df7ae2045-3a5c-4ba3-94ae-4=
d76d5a5f9c5
> To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
> To: "Johan Hovold" <johan@kernel.org>
> To: <linux-usb@vger.kernel.org>
> To: "Linus Torvalds" <torvalds@ppc970.osdl.org>
>
> ---
> diff --git a/drivers/usb/serial/kobil_sct.c b/drivers/usb/serial/kobil_sc=
t.c
> index 4a622cf8e..5d180f0f1 100644
> --- a/drivers/usb/serial/kobil_sct.c
> +++ b/drivers/usb/serial/kobil_sct.c
> @@ -52,6 +52,7 @@ static void kobil_close(struct usb_serial_port *port);
>  static int  kobil_write(struct tty_struct *tty, struct usb_serial_port *=
port,
>                          const unsigned char *buf, int count);
>  static unsigned int kobil_write_room(struct tty_struct *tty);
> +static unsigned int kobil_chars_in_buffer(struct tty_struct *tty);
>  static int  kobil_ioctl(struct tty_struct *tty,
>                         unsigned int cmd, unsigned long arg);
>  static int  kobil_tiocmget(struct tty_struct *tty);
> @@ -80,6 +81,7 @@ static struct usb_serial_driver kobil_device =3D {
>         .description =3D          "KOBIL USB smart card terminal",
>         .id_table =3D             id_table,
>         .num_ports =3D            1,
> +       .num_interrupt_in =3D     1,
>         .num_interrupt_out =3D    1,
>         .port_probe =3D           kobil_port_probe,
>         .port_remove =3D          kobil_port_remove,
> @@ -92,6 +94,7 @@ static struct usb_serial_driver kobil_device =3D {
>         .close =3D                kobil_close,
>         .write =3D                kobil_write,
>         .write_room =3D           kobil_write_room,
> +       .chars_in_buffer =3D      kobil_chars_in_buffer,
>         .read_int_callback =3D    kobil_read_int_callback,
>         .write_int_callback =3D   kobil_write_int_callback,
>  };
> @@ -101,12 +104,77 @@ static struct usb_serial_driver * const serial_driv=
ers[] =3D {
>  };
>
>  struct kobil_private {
> +       spinlock_t lock;
>         unsigned char buf[KOBIL_BUF_LENGTH]; /* buffer for the APDU to se=
nd */
> -       int filled;  /* index of the last char in buf */
> -       int cur_pos; /* index of the next char to send in buf */
> +       int filled;  /* number of buffered bytes in buf */
> +       int cur_pos; /* number of completed bytes in buf */
> +       bool is_open;
> +       bool reading;
> +       bool writing;
>         __u16 device_type;
>  };
>
> +static bool kobil_is_half_duplex(const struct kobil_private *priv)
> +{
> +       return priv->device_type =3D=3D KOBIL_ADAPTER_B_PRODUCT_ID ||
> +              priv->device_type =3D=3D KOBIL_ADAPTER_K_PRODUCT_ID;
> +}
> +
> +static bool kobil_apdu_complete(const struct kobil_private *priv)
> +{
> +       /* TWIN, KAAN SIM and adapter K use the same protocol. */
> +       if (priv->device_type =3D=3D KOBIL_ADAPTER_B_PRODUCT_ID)
> +               return priv->filled > 3 && priv->filled >=3D priv->buf[2]=
 + 4;
> +
> +       return priv->filled > 2 && priv->filled >=3D priv->buf[1] + 3;
> +}
> +
> +static int kobil_submit_read_urb(struct usb_serial_port *port)
> +{
> +       struct kobil_private *priv =3D usb_get_serial_port_data(port);
> +       int result;
> +
> +       lockdep_assert_held(&priv->lock);
> +
> +       if (!priv->is_open || priv->reading)
> +               return 0;
> +
> +       result =3D usb_submit_urb(port->interrupt_in_urb, GFP_ATOMIC);
> +       if (!result)
> +               priv->reading =3D true;
> +       else if (result !=3D -EPERM && result !=3D -ENODEV)
> +               dev_err(&port->dev, "%s - failed submitting read urb: %d\=
n",
> +                       __func__, result);
> +
> +       return result;
> +}
> +
> +static int kobil_submit_write_urb(struct usb_serial_port *port)
> +{
> +       struct kobil_private *priv =3D usb_get_serial_port_data(port);
> +       int todo, length, result;
> +
> +       lockdep_assert_held(&priv->lock);
> +
> +       todo =3D priv->filled - priv->cur_pos;
> +       length =3D min(todo, port->interrupt_out_size);
> +       memcpy(port->interrupt_out_buffer, priv->buf + priv->cur_pos, len=
gth);
> +       port->interrupt_out_urb->transfer_buffer_length =3D length;
> +
> +       result =3D usb_submit_urb(port->interrupt_out_urb, GFP_ATOMIC);
> +       if (result) {
> +               if (result !=3D -EPERM && result !=3D -ENODEV)
> +                       dev_err(&port->dev,
> +                               "%s - failed submitting write urb: %d\n",
> +                               __func__, result);
> +               priv->writing =3D false;
> +               priv->filled =3D 0;
> +               priv->cur_pos =3D 0;
> +       }
> +
> +       return result;
> +}
> +
>  static int kobil_ctrl_send(struct usb_serial_port *port, u8 req, u16 val=
)
>  {
>         return usb_control_msg(port->serial->dev,
> @@ -128,12 +196,14 @@ static int kobil_port_probe(struct usb_serial_port =
*port)
>         struct usb_serial *serial =3D port->serial;
>         struct kobil_private *priv;
>
> -       priv =3D kmalloc_obj(struct kobil_private);
> +       if (!port->interrupt_out_size)
> +               return -EINVAL;
> +
> +       priv =3D kzalloc_obj(*priv);
>         if (!priv)
>                 return -ENOMEM;
>
> -       priv->filled =3D 0;
> -       priv->cur_pos =3D 0;
> +       spin_lock_init(&priv->lock);
>         priv->device_type =3D le16_to_cpu(serial->dev->descriptor.idProdu=
ct);
>
>         switch (priv->device_type) {
> @@ -217,128 +287,221 @@ static int kobil_open(struct tty_struct *tty, str=
uct usb_serial_port *port)
>                 result =3D kobil_ctrl_send(port, SUSBCRequest_Misc, SUSBC=
R_MSC_ResetAllQueues);
>                 dev_dbg(dev, "%s - Send reset_all_queues URB returns: %i\=
n", __func__, result);
>         }
> -       if (priv->device_type =3D=3D KOBIL_USBTWIN_PRODUCT_ID ||
> -                       priv->device_type =3D=3D KOBIL_ADAPTER_B_PRODUCT_=
ID ||
> -                       priv->device_type =3D=3D KOBIL_KAAN_SIM_PRODUCT_I=
D) {
> +       kfree(transfer_buffer);
> +
> +       spin_lock_irq(&priv->lock);
> +       priv->filled =3D 0;
> +       priv->cur_pos =3D 0;
> +       priv->writing =3D false;
> +       priv->reading =3D false;
> +       priv->is_open =3D true;
> +       if (priv->device_type !=3D KOBIL_ADAPTER_K_PRODUCT_ID) {
>                 /* start reading (Adapter B 'cause PNP string) */
> -               result =3D usb_submit_urb(port->interrupt_in_urb, GFP_KER=
NEL);
> +               result =3D kobil_submit_read_urb(port);
>                 dev_dbg(dev, "%s - Send read URB returns: %i\n", __func__=
, result);
>         }
> +       spin_unlock_irq(&priv->lock);
>
> -       kfree(transfer_buffer);
>         return 0;
>  }
>
>
>  static void kobil_close(struct usb_serial_port *port)
>  {
> +       struct kobil_private *priv =3D usb_get_serial_port_data(port);
> +
>         /* FIXME: Add rts/dtr methods */
> +       spin_lock_irq(&priv->lock);
> +       priv->is_open =3D false;
> +       priv->writing =3D false;
> +       priv->filled =3D 0;
> +       priv->cur_pos =3D 0;
> +       spin_unlock_irq(&priv->lock);
> +
>         usb_kill_urb(port->interrupt_out_urb);
>         usb_kill_urb(port->interrupt_in_urb);
> +
> +       spin_lock_irq(&priv->lock);
> +       priv->reading =3D false;
> +       spin_unlock_irq(&priv->lock);
>  }
>
>
>  static void kobil_read_int_callback(struct urb *urb)
>  {
> -       int result;
>         struct usb_serial_port *port =3D urb->context;
> +       struct kobil_private *priv =3D usb_get_serial_port_data(port);
>         unsigned char *data =3D urb->transfer_buffer;
>         int status =3D urb->status;
> +       unsigned long flags;
> +       bool wakeup =3D false;
> +       int result;
>
>         if (status) {
>                 dev_dbg(&port->dev, "%s - Read int status not zero: %d\n"=
, __func__, status);
> -               return;
> -       }
> -
> -       if (urb->actual_length) {
> +       } else if (urb->actual_length) {
>                 usb_serial_debug_data(&port->dev, __func__, urb->actual_l=
ength,
> -                                                                       d=
ata);
> +                                     data);
>                 tty_insert_flip_string(&port->port, data, urb->actual_len=
gth);
>                 tty_flip_buffer_push(&port->port);
>         }
>
> -       result =3D usb_submit_urb(port->interrupt_in_urb, GFP_ATOMIC);
> -       dev_dbg(&port->dev, "%s - Send read URB returns: %i\n", __func__,=
 result);
> +       spin_lock_irqsave(&priv->lock, flags);
> +       priv->reading =3D false;
> +       if (!priv->is_open) {
> +               spin_unlock_irqrestore(&priv->lock, flags);
> +               return;
> +       }
> +
> +       if (kobil_is_half_duplex(priv) && priv->writing) {
> +               if (status =3D=3D -ENOENT || status =3D=3D -ESHUTDOWN) {
> +                       priv->writing =3D false;
> +                       priv->filled =3D 0;
> +                       priv->cur_pos =3D 0;
> +                       wakeup =3D true;
> +               } else {
> +                       result =3D kobil_submit_write_urb(port);
> +                       if (result) {
> +                               wakeup =3D true;
> +                               if (!status || status =3D=3D -ECONNRESET)
> +                                       kobil_submit_read_urb(port);
> +                       }
> +               }
> +       } else if (!status || status =3D=3D -ECONNRESET) {
> +               result =3D kobil_submit_read_urb(port);
> +               dev_dbg(&port->dev, "%s - Send read URB returns: %i\n", _=
_func__, result);
> +       }
> +       spin_unlock_irqrestore(&priv->lock, flags);
> +
> +       if (wakeup)
> +               usb_serial_port_softint(port);
>  }
>
>
>  static void kobil_write_int_callback(struct urb *urb)
>  {
> +       struct usb_serial_port *port =3D urb->context;
> +       struct kobil_private *priv =3D usb_get_serial_port_data(port);
> +       int status =3D urb->status;
> +       unsigned long flags;
> +       int result;
> +
> +       spin_lock_irqsave(&priv->lock, flags);
> +       if (!priv->is_open || !priv->writing) {
> +               spin_unlock_irqrestore(&priv->lock, flags);
> +               return;
> +       }
> +
> +       if (status) {
> +               dev_dbg(&port->dev, "%s - write int status: %d\n", __func=
__, status);
> +               priv->writing =3D false;
> +               priv->filled =3D 0;
> +               priv->cur_pos =3D 0;
> +               if (kobil_is_half_duplex(priv) &&
> +                   status !=3D -ENOENT && status !=3D -ESHUTDOWN)
> +                       kobil_submit_read_urb(port);
> +               spin_unlock_irqrestore(&priv->lock, flags);
> +               usb_serial_port_softint(port);
> +               return;
> +       }
> +
> +       priv->cur_pos +=3D urb->transfer_buffer_length;
> +       if (priv->cur_pos < priv->filled) {
> +               result =3D kobil_submit_write_urb(port);
> +               if (!result) {
> +                       spin_unlock_irqrestore(&priv->lock, flags);
> +                       return;
> +               }
> +       } else {
> +               priv->writing =3D false;
> +               priv->filled =3D 0;
> +               priv->cur_pos =3D 0;
> +       }
> +
> +       if (kobil_is_half_duplex(priv))
> +               kobil_submit_read_urb(port);
> +
> +       spin_unlock_irqrestore(&priv->lock, flags);
> +       usb_serial_port_softint(port);
>  }
>
>
>  static int kobil_write(struct tty_struct *tty, struct usb_serial_port *p=
ort,
>                         const unsigned char *buf, int count)
>  {
> -       struct kobil_private *priv;
> -       int length, todo, result;
> +       struct kobil_private *priv =3D usb_get_serial_port_data(port);
> +       unsigned long flags;
> +       bool unlink_read =3D false;
> +       int result =3D 0;
>
>         if (count =3D=3D 0) {
>                 dev_dbg(&port->dev, "%s - write request of 0 bytes\n", __=
func__);
>                 return 0;
>         }
>
> -       priv =3D usb_get_serial_port_data(port);
> -
> -       if (count > (KOBIL_BUF_LENGTH - priv->filled)) {
> -               dev_dbg(&port->dev, "%s - Error: write request bigger tha=
n buffer size\n", __func__);
> -               return -ENOMEM;
> +       spin_lock_irqsave(&priv->lock, flags);
> +       if (!priv->is_open || priv->writing) {
> +               spin_unlock_irqrestore(&priv->lock, flags);
> +               return 0;
>         }
>
> +       count =3D min(count, KOBIL_BUF_LENGTH - priv->filled);
> +
>         /* Copy data to buffer */
>         memcpy(priv->buf + priv->filled, buf, count);
>         usb_serial_debug_data(&port->dev, __func__, count, priv->buf + pr=
iv->filled);
> -       priv->filled =3D priv->filled + count;
> -
> -       /* only send complete block. TWIN, KAAN SIM and adapter K
> -          use the same protocol. */
> -       if (((priv->device_type !=3D KOBIL_ADAPTER_B_PRODUCT_ID) && (priv=
->filled > 2) && (priv->filled >=3D (priv->buf[1] + 3))) ||
> -            ((priv->device_type =3D=3D KOBIL_ADAPTER_B_PRODUCT_ID) && (p=
riv->filled > 3) && (priv->filled >=3D (priv->buf[2] + 4)))) {
> -               /* stop reading (except TWIN and KAAN SIM) */
> -               if (priv->device_type =3D=3D KOBIL_ADAPTER_B_PRODUCT_ID |=
|
> -                               priv->device_type =3D=3D KOBIL_ADAPTER_K_=
PRODUCT_ID) {
> -                       usb_kill_urb(port->interrupt_in_urb);
> -               }
> -
> -               todo =3D priv->filled - priv->cur_pos;
> +       priv->filled +=3D count;
>
> -               while (todo > 0) {
> -                       /* max 8 byte in one urb (endpoint size) */
> -                       length =3D min(todo, port->interrupt_out_size);
> -                       /* copy data to transfer buffer */
> -                       memcpy(port->interrupt_out_buffer,
> -                                       priv->buf + priv->cur_pos, length=
);
> -                       port->interrupt_out_urb->transfer_buffer_length =
=3D length;
> +       /* only send complete block */
> +       if (kobil_apdu_complete(priv)) {
> +               priv->writing =3D true;
> +               priv->cur_pos =3D 0;
> +               if (kobil_is_half_duplex(priv) && priv->reading)
> +                       unlink_read =3D true;
> +               else
> +                       result =3D kobil_submit_write_urb(port);
> +       }
> +       spin_unlock_irqrestore(&priv->lock, flags);
>
> -                       priv->cur_pos =3D priv->cur_pos + length;
> -                       result =3D usb_submit_urb(port->interrupt_out_urb=
,
> -                                       GFP_ATOMIC);
> -                       dev_dbg(&port->dev, "%s - Send write URB returns:=
 %i\n", __func__, result);
> -                       todo =3D priv->filled - priv->cur_pos;
> +       if (unlink_read)
> +               usb_unlink_urb(port->interrupt_in_urb);
>
> -                       if (todo > 0)
> -                               msleep(24);
> -               }
> -
> -               priv->filled =3D 0;
> -               priv->cur_pos =3D 0;
> +       if (result < 0)
> +               return result;
>
> -               /* start reading (except TWIN and KAAN SIM) */
> -               if (priv->device_type =3D=3D KOBIL_ADAPTER_B_PRODUCT_ID |=
|
> -                               priv->device_type =3D=3D KOBIL_ADAPTER_K_=
PRODUCT_ID) {
> -                       result =3D usb_submit_urb(port->interrupt_in_urb,
> -                                       GFP_ATOMIC);
> -                       dev_dbg(&port->dev, "%s - Send read URB returns: =
%i\n", __func__, result);
> -               }
> -       }
>         return count;
>  }
>
>
>  static unsigned int kobil_write_room(struct tty_struct *tty)
>  {
> -       /* FIXME */
> -       return 8;
> +       struct usb_serial_port *port =3D tty->driver_data;
> +       struct kobil_private *priv =3D usb_get_serial_port_data(port);
> +       unsigned long flags;
> +       unsigned int room =3D 0;
> +
> +       spin_lock_irqsave(&priv->lock, flags);
> +       if (priv->is_open && !priv->writing)
> +               room =3D KOBIL_BUF_LENGTH - priv->filled;
> +       spin_unlock_irqrestore(&priv->lock, flags);
> +
> +       return room;
> +}
> +
> +
> +static unsigned int kobil_chars_in_buffer(struct tty_struct *tty)
> +{
> +       struct usb_serial_port *port =3D tty->driver_data;
> +       struct kobil_private *priv =3D usb_get_serial_port_data(port);
> +       unsigned long flags;
> +       unsigned int chars =3D 0;
> +
> +       spin_lock_irqsave(&priv->lock, flags);
> +       if (priv->is_open && priv->writing)
> +               chars =3D priv->filled - priv->cur_pos;
> +       spin_unlock_irqrestore(&priv->lock, flags);
> +
> +       return chars;
>  }
>
>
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
-upstream-moderation/93f47100-892a-4cc2-ba5f-8c10e26dbf08%40mail.kernel.org=
.
