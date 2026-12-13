Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797199520;
	b=jqXdWx72ZP2y2KrRs0sFNyZZwllVakCl9y8CUBEhR7+a/FVHLb+7VPwW02UTY9r6pZug
	 cAk9hNMsZH0zt+vktgJOYR5heuvcfs4Bf9VCR0x2TC5gRaoWTT60ztzhHJCLlXxmqQwLW
	 xBybl2AyiaNYFgvT/FBFcKd6dz0ZX+A7gWFRXoWyNPNP5C2Mi6AYXLuHuXyjzzsAlJtKW
	 j3GJpcHZ8VaX0kXGoGgUCGNtqyc6ILFHHU71cDOa886EhCdp2FMLvcVAzcDqEfrJI1Etz
	 /l3N3F6HlbhY22Vo16W+NzLfkuFUraqhcb1AioYjGcu7kHKzERCNMiPdtoA24ZJbkJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qjy4uZM2VomUeVxqvyIm6nZH3gPS/BHcR2fCUHsBey4=;
	b=MCUkAxo/5XenpbraR9Q1tl8UbtHuZ0n+TwC3sJ4m/43bSKIiwuEwssyePxQwdg2F0nWW
	 GrcEBv9r6DIUJi8rIIOkzup2RENuIvPhZRtCoU52450T8NE7pLmKWTM2Qm2SH2W5NZ6jW
	 rEVFnAd0UkZpYQXw3y6YRO9T7tNuKWcCeK+0q22lp0HUyYUNfvYFKWmapQ7lZ2o3PEyx+
	 pbDksO5B2lJ3uimfDUNdFPgOpIimLvZYsCcOXAQNfuUl8bcI6izR++4c51AxaSc73SlJ7
	 Shx5fSCcU7wDRfKnZE/gTlemahyseDIWd2vp+2IBWx98QtPGEOFh8ofP2ojKGeFD6xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VoIjQIMU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC0C606A31D
	for <syzbot@lists.linux.dev>; Sun, 13 Dec 2026 22:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VoIjQIMU
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71aea92f666so1695827eaf.2
        for <syzbot@lists.linux.dev>; Sun, 13 Dec 2026 14:05:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797199519; cv=none;
        d=google.com; s=arc-20260327;
        b=DqE7RaX/r7ZjQFZkGTduxj4H/2bKYop+umBrhHNjDLIc+ZORQz5rKyqResOhTrfN+E
         Wtk//z9vkYA7O8yqBDrPvl8eugNQGxpu+PGKwY/kc6Qh5gqK6EYXaGmnQDr+FX1sEv5H
         KueQoplZuDDOSichQLr1i2CnVPyCost8XfhboiFkElQrxCZ+dW1TrfndJ4DvWKiZgfTA
         3I2oDiqNAAB3bPyDYWYJio2UO8u4GQBKtNcpqwPI0jMF55AdnHUkgYRrnLxUwf+lwbSe
         V9rVD4nJjmJY89krZ80OGP+xB5HzwdI0J1omOi0IoE/t/GSoF5Sygf6J2GaDpQuxjtXh
         1/Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qjy4uZM2VomUeVxqvyIm6nZH3gPS/BHcR2fCUHsBey4=;
        fh=YIqSjc644auuUgObJy42YznLMNiXKttQ34vIIrYgb58=;
        b=L2Z7goQ6Zty5qWPxcT8I2w9BKk3G4+bTY7b0Mfy9j+3pnuzVQl/UA4NXzPHLD+kGgS
         jeR9rV1eJCyx9UHu6lQdDw/mEZUjjmKr/lfZIuGQ1La8ZI/uMONzRq3iwHcrtEINJU4k
         DvLy3HUsArGL+POVCXZa2ySLHyRCTAZB06tPUZVFr0YYAk/IbPh4UtU6DlpoMq7m0Czs
         fsNEHdmKkfup0FkWPbT3atW7nBA69uOn9R3YYuI+nBfhdy6HYIonvnCtPbbTfmkLpXCC
         npvJLWUYKZFzy5EzjomTamhf0vuXIFDqWu5lbNEWI8jdDxZ5U36Gbrorp6msLdj2ojAB
         /9pw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797199519; x=1797804319; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qjy4uZM2VomUeVxqvyIm6nZH3gPS/BHcR2fCUHsBey4=;
        b=VoIjQIMUasYHBXK2JcRY1jKS0D9jq+mwPlunHF4aXPaCUsmjIMDxFlfUCrrCKQIKpA
         l3ywPnZ/1IFpqVTtLIpnDB07ZhMpi9ft4bvWwoIw1xiQmp0BYYoNW0vMRr86LT89jlwe
         jWDUFQVj13WmXACLdIjwWZIKdfQnlPkpNOBQFxxUI5IwPjkdlO4sqwZtJn6E01lWaaIw
         HIpOdqi7+ni1i6VyJsh4aMG0ZoVyLwC00+OMsUYz7a6D1CUe789h/HYjaLg7+gd8pUeR
         nojb+lIDRWDU5cWyQWPkAMK0kOtX05ybKvvShjHBt6CZvINlFNWRT8OW8f4cwZpF1QMq
         Ph2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199519; x=1797804319;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qjy4uZM2VomUeVxqvyIm6nZH3gPS/BHcR2fCUHsBey4=;
        b=HnBPCXfijYSgStbruP8YNwS5hITg3LExXBHtqHwNXD5cb7fVv86+yU+tV9ZQzSJu4L
         MBC7TgxRRHGda6Ocd4eNvpwYVAeOhyDTlrgGHonZVmihYW2OBNiVt6/lfEZN2Cp4bpwV
         orXew68eyWVazjImmLHEctE3ofCTPFJmObGDSGat75YT834wXzTzthmJnpW6jQ6/cdrK
         aHamwqWQ6ls2KxL4RyN+PAYjaJ0pnVtExZAv8gFXVj071LpIDqV9Vbt6E08jyD5WgrxQ
         WYTmvYUci8RwxSjq3zt5uy0h0YNMNWOwcerfi2U75Ss8eHzEkBceyRuytR5z+FqBIG5C
         j0GQ==
X-Forwarded-Encrypted: i=1; AL+hErH7uMjO1TN6DD/rBblKyzcENGGNQqhW67EsnLX9a9UDuGJUAWpfG/PZKJjCnL3Wqndl1cxYDmk=@lists.linux.dev
X-Gm-Message-State: APuU4Z8/aaX1O/1zojnMl5/Y5pjG+q07B+pnetUz8BctuVj1ZiuaP7k7
	GGiosJXVeXeoc2vaSvlBihr/PPSFOY5/En3gPWxw8m+fojdAKlsFrjtMJyv/FGaT7bKNs5tK0N7
	hiXqcZFyj67W6LSwxlXnB0FV9eAOHOasnMQL6IV+z
X-Gm-Gg: AZFdTZfONzYdN1EB9BWhbsi6cjiSXVY1QMvNTm5TMwQFLwIAcZz13Ofh+j6PA5iqDQG
	14cYy79qBXvC8VXU15sPLgfs7wc9zZ2lWJok9swlpirmsarr25s3O4iqxsIZNXtbc7jJRTUgICx
	7tRODs7t8ejz78Ozq2DVQxJQU8dDZGie+sYDaP+rVLn7lkKHAWqQw3gJQxUzHGz1KqyF2om+sdn
	vlV48RGyzdfqDa8cocJssDl1+iwQcLXMQElRXKOZMyJKy4mrsnufGS8O/PYs5n+mgeqkQODG3xa
	7s+4EQWtPaqr2TmTtt41vWk+6QMkHA/Ef9kDCYx8Vfdc/g+zBfxtT9rMI+d3RC+8PDFCTGy6aHP
	FSIBv0e0dQI/GpplJkCPWnuX9UFdpX5g7e1spEtRQ4RbtQkyeXK0qkGZS6P3bZdyGjO82KJcHIu
	NJSJoqGHtgVDcj6qYYPHXzVNLIU3LZeTb5Purduh8uVgUopKGakJQMnO6LFEwBER6/swtUX5Gtk
	bYlr/TM/0sk2Rm/k7wm9A9S0NIdQG3Q/PkkIrvv6BxM0p1k5pE=
X-Received: by 2002:a05:6820:209:b0:6b3:752a:53c9 with SMTP id
 006d021491bc7-71c621f1c80mr4894741eaf.2.1797199518545; Sun, 13 Dec 2026
 14:05:18 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <5064febc-0d82-4138-aea9-0c59daf374d6@mail.kernel.org>
In-Reply-To: <5064febc-0d82-4138-aea9-0c59daf374d6@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Sun, 13 Dec 2026 23:05:07 +0100
X-Gm-Features: Aa3M54rB1aFDoNKqBtNE7DL_5scoSDFPTFqYHeoGkI6eB4lkO9D4tFXdYBmpvXs
Message-ID: <CANp29Y4z2n-qBy68btRSevGNM3P2yqFwULwX6kst7B7Htf_9bg@mail.gmail.com>
Subject: Re: [PATCH RFC] usb: gadget: deep-copy strings and synchronize
 configfs accesses
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Too big

#syz reject

On Sun, Dec 13, 2026 at 3:42=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> When binding a configfs USB gadget in configfs_composite_bind(),
> usb_gstrings_attach() calls copy_gadget_strings() to attach device and
> configuration strings to cdev->gstrings. Previously, copy_gadget_strings(=
)
> only shallow-copied the usb_string.s pointers, leaving cdev->gstrings
> pointing directly to buffers managed by configfs (such as gs->manufacture=
r
> or cn->configuration). If userspace removed a configfs strings directory
> while the gadget remained bound, gadget_language_attr_release() or
> gadget_config_name_attr_release() freed those buffers while cdev->gstring=
s
> still referenced them. Subsequent string descriptor requests in
> composite_setup() -> get_string() -> usb_gadget_get_string() then called
> strlen() on the freed pointer, triggering a slab-use-after-free. In
> addition, configfs string attribute accesses and list modifications were
> not serialized with gi->lock against configfs_composite_bind(), list_del(=
)
> ran in .release callbacks without gi->lock, gadget_language_string_drop()
> omitted config_item_put() and leaked struct gadget_string, and
> configfs_composite_bind() left stale string IDs and cdev->usb_strings set
> when rebinding with empty string lists.
>
> Update copy_gadget_strings() to allocate storage for and deep-copy all
> non-empty usb_string.s strings into the usb_gadget_string_container buffe=
r,
> and clear cdev->usb_strings in composite_dev_cleanup(). Guard configfs
> string attribute reads/writes and language/string creation and removal wi=
th
> gi->lock, move list_del() from the .release callbacks into .drop_item und=
er
> gi->lock, and add the missing config_item_put() in
> gadget_language_string_drop(). Also reset iManufacturer, iProduct,
> iSerialNumber, cdev.usb_strings, and c->iConfiguration in
> configfs_composite_bind() when the corresponding string lists are empty.
>
> Fixes: 88af8bbe4ef7 ("usb: gadget: the start of the configfs interface")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemin=
i-3.8-flash syzbot
> Reported-by: syzbot+1eb2c54aba66afae2cc1@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D1eb2c54aba66afae2cc1
> Link: https://syzkaller.appspot.com/ai_job?id=3Ddb6ced26-f627-4a3f-8aba-8=
b357ab804f4
> To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
> To: <linux-usb@vger.kernel.org>
> To: "Neill Kapron" <nkapron@google.com>
> To: "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>
>
> ---
> diff --git a/drivers/usb/gadget/composite.c b/drivers/usb/gadget/composit=
e.c
> index de6776850..6dd80ae75 100644
> --- a/drivers/usb/gadget/composite.c
> +++ b/drivers/usb/gadget/composite.c
> @@ -14,6 +14,7 @@
>  #include <linux/device.h>
>  #include <linux/utsname.h>
>  #include <linux/bitfield.h>
> +#include <linux/overflow.h>
>  #include <linux/uuid.h>
>
>  #include <linux/usb/composite.h>
> @@ -1410,21 +1411,36 @@ static struct usb_gadget_string_container *copy_g=
adget_strings(
>         struct usb_gadget_strings **gs_array;
>         struct usb_gadget_strings *gs;
>         struct usb_string *s;
> -       unsigned mem;
> +       size_t struct_mem;
> +       size_t str_mem =3D 0;
> +       size_t str_rem;
>         unsigned n_gs;
>         unsigned n_s;
>         void *stash;
> +       char *str_buf;
>
> -       mem =3D sizeof(*uc);
> -       mem +=3D sizeof(void *) * (n_gstrings + 1);
> -       mem +=3D sizeof(struct usb_gadget_strings) * n_gstrings;
> -       mem +=3D sizeof(struct usb_string) * (n_strings + 1) * (n_gstring=
s);
> -       uc =3D kmalloc(mem, GFP_KERNEL);
> +       struct_mem =3D sizeof(*uc);
> +       struct_mem +=3D sizeof(void *) * (n_gstrings + 1);
> +       struct_mem +=3D sizeof(struct usb_gadget_strings) * n_gstrings;
> +       struct_mem +=3D sizeof(struct usb_string) * (n_strings + 1) * n_g=
strings;
> +
> +       for (n_gs =3D 0; n_gs < n_gstrings; n_gs++) {
> +               struct usb_string *org_s =3D sp[n_gs]->strings;
> +
> +               for (n_s =3D 0; n_s < n_strings; n_s++, org_s++) {
> +                       if (org_s->s && org_s->s[0])
> +                               str_mem +=3D strlen(org_s->s) + 1;
> +               }
> +       }
> +
> +       uc =3D kmalloc(size_add(struct_mem, str_mem), GFP_KERNEL);
>         if (!uc)
>                 return ERR_PTR(-ENOMEM);
>         gs_array =3D get_containers_gs(uc);
>         stash =3D uc->stash;
>         stash +=3D sizeof(void *) * (n_gstrings + 1);
> +       str_buf =3D (char *)uc + struct_mem;
> +       str_rem =3D str_mem;
>         for (n_gs =3D 0; n_gs < n_gstrings; n_gs++) {
>                 struct usb_string *org_s;
>
> @@ -1438,10 +1454,16 @@ static struct usb_gadget_string_container *copy_g=
adget_strings(
>                 for (n_s =3D 0; n_s < n_strings; n_s++) {
>                         s =3D stash;
>                         stash +=3D sizeof(struct usb_string);
> -                       if (org_s->s)
> -                               s->s =3D org_s->s;
> -                       else
> +                       if (org_s->s && org_s->s[0] && str_rem) {
> +                               ssize_t copied =3D strscpy(str_buf, org_s=
->s, str_rem);
> +                               size_t len =3D (copied < 0 ? str_rem - 1 =
: copied) + 1;
> +
> +                               s->s =3D str_buf;
> +                               str_buf +=3D len;
> +                               str_rem -=3D len;
> +                       } else {
>                                 s->s =3D "";
> +                       }
>                         org_s++;
>                 }
>                 s =3D stash;
> @@ -1460,9 +1482,9 @@ static struct usb_gadget_string_container *copy_gad=
get_strings(
>   * @sp: an array of usb_gadget_strings to attach.
>   * @n_strings: number of entries in each usb_strings array (sp[]->string=
s)
>   *
> - * This function will create a deep copy of usb_gadget_strings and usb_s=
tring
> - * and attach it to the cdev. The actual string (usb_string.s) will not =
be
> - * copied but only a referenced will be made. The struct usb_gadget_stri=
ngs
> + * This function will create a deep copy of usb_gadget_strings, usb_stri=
ng,
> + * and the string character data (usb_string.s) and attach it to the cde=
v.
> + * The struct usb_gadget_strings
>   * array may contain multiple languages and should be NULL terminated.
>   * The ->language pointer of each struct usb_gadget_strings has to conta=
in the
>   * same amount of entries.
> @@ -2510,6 +2532,7 @@ void composite_dev_cleanup(struct usb_composite_dev=
 *cdev)
>                 cdev->req =3D NULL;
>         }
>         cdev->next_string_id =3D 0;
> +       cdev->usb_strings =3D NULL;
>         device_remove_file(&cdev->gadget->dev, &dev_attr_suspended);
>
>         /*
> diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.=
c
> index 568b2a0a6..17d38a915 100644
> --- a/drivers/usb/gadget/configfs.c
> +++ b/drivers/usb/gadget/configfs.c
> @@ -1,4 +1,5 @@
>  // SPDX-License-Identifier: GPL-2.0
> +#include <linux/cleanup.h>
>  #include <linux/configfs.h>
>  #include <linux/module.h>
>  #include <linux/slab.h>
> @@ -390,6 +391,36 @@ static inline struct gadget_config_name *to_gadget_c=
onfig_name(
>                          group);
>  }
>
> +static inline struct gadget_info *config_usb_cfg_to_gadget_info(
> +               struct config_usb_cfg *cfg)
> +{
> +       return cfg_to_gadget_info(cfg);
> +}
> +
> +static inline struct gadget_info *gadget_language_to_gadget_info(
> +               struct gadget_language *gs)
> +{
> +       return container_of(to_config_group(gs->group.cg_item.ci_parent),
> +                           struct gadget_info, strings_group);
> +}
> +
> +static inline struct gadget_info *gadget_config_name_to_gadget_info(
> +               struct gadget_config_name *cn)
> +{
> +       struct config_usb_cfg *cfg;
> +
> +       cfg =3D container_of(to_config_group(cn->group.cg_item.ci_parent)=
,
> +                          struct config_usb_cfg, strings_group);
> +       return cfg_to_gadget_info(cfg);
> +}
> +
> +static inline struct gadget_info *gadget_string_item_to_gadget_info(
> +               struct config_item *item)
> +{
> +       return gadget_language_to_gadget_info(
> +                       to_gadget_language(item->ci_parent));
> +}
> +
>  static inline struct usb_function_instance *to_usb_function_instance(
>                 struct config_item *item)
>  {
> @@ -685,8 +716,6 @@ static void gadget_config_name_attr_release(struct co=
nfig_item *item)
>         struct gadget_config_name *cn =3D to_gadget_config_name(item);
>
>         kfree(cn->configuration);
> -
> -       list_del(&cn->list);
>         kfree(cn);
>  }
>
> @@ -794,8 +823,6 @@ static void gadget_language_attr_release(struct confi=
g_item *item)
>         kfree(gs->manufacturer);
>         kfree(gs->product);
>         kfree(gs->serialnumber);
> -
> -       list_del(&gs->list);
>         kfree(gs);
>  }
>
> @@ -806,32 +833,34 @@ static const struct configfs_item_operations gadget=
_language_langid_item_ops =3D {
>  static ssize_t gadget_string_id_show(struct config_item *item, char *pag=
e)
>  {
>         struct gadget_string *string =3D to_gadget_string(item);
> -       int ret;
> +       struct gadget_info *gi =3D gadget_string_item_to_gadget_info(item=
);
>
> -       ret =3D sprintf(page, "%u\n", string->usb_string.id);
> -       return ret;
> +       guard(mutex)(&gi->lock);
> +       return sprintf(page, "%u\n", string->usb_string.id);
>  }
>  CONFIGFS_ATTR_RO(gadget_string_, id);
>
>  static ssize_t gadget_string_s_show(struct config_item *item, char *page=
)
>  {
>         struct gadget_string *string =3D to_gadget_string(item);
> -       int ret;
> +       struct gadget_info *gi =3D gadget_string_item_to_gadget_info(item=
);
>
> -       ret =3D sysfs_emit(page, "%s\n", string->string);
> -       return ret;
> +       guard(mutex)(&gi->lock);
> +       return sysfs_emit(page, "%s\n", string->string);
>  }
>
>  static ssize_t gadget_string_s_store(struct config_item *item, const cha=
r *page,
>                                      size_t len)
>  {
>         struct gadget_string *string =3D to_gadget_string(item);
> +       struct gadget_info *gi =3D gadget_string_item_to_gadget_info(item=
);
>         int size =3D min(sizeof(string->string), len + 1);
>         ssize_t cpy_len;
>
>         if (len > USB_MAX_STRING_LEN)
>                 return -EINVAL;
>
> +       guard(mutex)(&gi->lock);
>         cpy_len =3D strscpy(string->string, page, size);
>         if (cpy_len > 0 && string->string[cpy_len - 1] =3D=3D '\n')
>                 string->string[cpy_len - 1] =3D 0;
> @@ -867,19 +896,23 @@ static struct config_item *gadget_language_string_m=
ake(struct config_group *grou
>  {
>         struct gadget_language *language;
>         struct gadget_string *string;
> +       struct gadget_info *gi;
>
>         language =3D to_gadget_language(&group->cg_item);
> +       gi =3D gadget_language_to_gadget_info(language);
>
>         string =3D kzalloc_obj(*string);
>         if (!string)
>                 return ERR_PTR(-ENOMEM);
>
> -       string->usb_string.id =3D language->nstrings++;
>         string->usb_string.s =3D string->string;
> -       list_add_tail(&string->list, &language->gadget_strings);
> -
>         config_item_init_type_name(&string->item, name, &gadget_string_ty=
pe);
>
> +       scoped_guard(mutex, &gi->lock) {
> +               string->usb_string.id =3D language->nstrings++;
> +               list_add_tail(&string->list, &language->gadget_strings);
> +       }
> +
>         return &string->item;
>  }
>
> @@ -888,17 +921,23 @@ static void gadget_language_string_drop(struct conf=
ig_group *group,
>  {
>         struct gadget_language *language;
>         struct gadget_string *string;
> +       struct gadget_info *gi;
>         unsigned int i =3D USB_GADGET_FIRST_AVAIL_IDX;
>
>         language =3D to_gadget_language(&group->cg_item);
> +       gi =3D gadget_language_to_gadget_info(language);
>         string =3D to_gadget_string(item);
>
> -       list_del(&string->list);
> -       language->nstrings--;
> +       scoped_guard(mutex, &gi->lock) {
> +               list_del(&string->list);
> +               language->nstrings--;
>
> -       /* Reset the ids for the language's strings to guarantee a contin=
uous set */
> -       list_for_each_entry(string, &language->gadget_strings, list)
> -               string->usb_string.id =3D i++;
> +               /* Reset the ids for the language's strings to guarantee =
a continuous set */
> +               list_for_each_entry(string, &language->gadget_strings, li=
st)
> +                       string->usb_string.id =3D i++;
> +       }
> +
> +       config_item_put(item);
>  }
>
>  static const struct configfs_group_operations gadget_language_langid_gro=
up_ops =3D {
> @@ -918,45 +957,47 @@ static struct config_group *gadget_language_make(st=
ruct config_group *group,
>  {
>         struct gadget_info *gi;
>         struct gadget_language *gs;
> -       struct gadget_language *new;
> +       struct gadget_language *new __free(kfree) =3D kzalloc_obj(*new);
>         int langs =3D 0;
>         int ret;
>
> -       new =3D kzalloc_obj(*new);
>         if (!new)
>                 return ERR_PTR(-ENOMEM);
>
>         ret =3D check_user_usb_string(name, &new->stringtab_dev);
>         if (ret)
> -               goto err;
> -       config_group_init_type_name(&new->group, name,
> -                                   &gadget_language_type);
> +               return ERR_PTR(ret);
>
>         gi =3D container_of(group, struct gadget_info, strings_group);
> -       ret =3D -EEXIST;
> +       guard(mutex)(&gi->lock);
>         list_for_each_entry(gs, &gi->string_list, list) {
>                 if (gs->stringtab_dev.language =3D=3D new->stringtab_dev.=
language)
> -                       goto err;
> +                       return ERR_PTR(-EEXIST);
>                 langs++;
>         }
> -       ret =3D -EOVERFLOW;
>         if (langs >=3D MAX_USB_STRING_LANGS)
> -               goto err;
> +               return ERR_PTR(-EOVERFLOW);
>
> -       list_add_tail(&new->list, &gi->string_list);
> +       config_group_init_type_name(&new->group, name,
> +                                   &gadget_language_type);
>         INIT_LIST_HEAD(&new->gadget_strings);
>
>         /* We have the default manufacturer, product and serialnumber str=
ings */
>         new->nstrings =3D 3;
> -       return &new->group;
> -err:
> -       kfree(new);
> -       return ERR_PTR(ret);
> +       list_add_tail(&new->list, &gi->string_list);
> +       return &no_free_ptr(new)->group;
>  }
>
>  static void gadget_language_drop(struct config_group *group,
>                                  struct config_item *item)
>  {
> +       struct gadget_info *gi =3D container_of(group, struct gadget_info=
,
> +                                             strings_group);
> +       struct gadget_language *gs =3D to_gadget_language(item);
> +
> +       scoped_guard(mutex, &gi->lock)
> +               list_del(&gs->list);
> +
>         config_item_put(item);
>  }
>
> @@ -1737,6 +1778,11 @@ static int configfs_composite_bind(struct usb_gadg=
et *gadget,
>                 gi->cdev.desc.iSerialNumber =3D s[USB_GADGET_SERIAL_IDX].=
id;
>
>                 gi->cdev.usb_strings =3D s;
> +       } else {
> +               gi->cdev.desc.iManufacturer =3D 0;
> +               gi->cdev.desc.iProduct =3D 0;
> +               gi->cdev.desc.iSerialNumber =3D 0;
> +               gi->cdev.usb_strings =3D NULL;
>         }
>
>         if (gi->use_webusb) {
> @@ -1796,6 +1842,8 @@ static int configfs_composite_bind(struct usb_gadge=
t *gadget,
>                                 goto err_comp_cleanup;
>                         }
>                         c->iConfiguration =3D s[0].id;
> +               } else {
> +                       c->iConfiguration =3D 0;
>                 }
>
>                 list_for_each_entry_safe(f, tmp, &cfg->func_list, list) {
> diff --git a/include/linux/usb/gadget_configfs.h b/include/linux/usb/gadg=
et_configfs.h
> index 23c1091e8..bf4499c14 100644
> --- a/include/linux/usb/gadget_configfs.h
> +++ b/include/linux/usb/gadget_configfs.h
> @@ -2,15 +2,20 @@
>  #ifndef __GADGET_CONFIGFS__
>  #define __GADGET_CONFIGFS__
>
> +#include <linux/cleanup.h>
>  #include <linux/configfs.h>
> +#include <linux/mutex.h>
> +#include <linux/slab.h>
>
>  #define GS_STRINGS_W(__struct, __name) \
>  static ssize_t __struct##_##__name##_store(struct config_item *item, \
>                 const char *page, size_t len)           \
>  {                                                      \
>         struct __struct *gs =3D to_##__struct(item);      \
> +       struct gadget_info *gi =3D __struct##_to_gadget_info(gs); \
>         int ret;                                        \
>                                                         \
> +       guard(mutex)(&gi->lock);                        \
>         ret =3D usb_string_copy(page, &gs->__name);       \
>         if (ret)                                        \
>                 return ret;                             \
> @@ -21,6 +26,9 @@ static ssize_t __struct##_##__name##_store(struct confi=
g_item *item, \
>  static ssize_t __struct##_##__name##_show(struct config_item *item, char=
 *page) \
>  {      \
>         struct __struct *gs =3D to_##__struct(item);      \
> +       struct gadget_info *gi =3D __struct##_to_gadget_info(gs); \
> +                                                       \
> +       guard(mutex)(&gi->lock);                        \
>         return sprintf(page, "%s\n", gs->__name ?: ""); \
>  }
>
> @@ -45,44 +53,49 @@ static const struct config_item_type struct_in##_lang=
id_type =3D {    \
>                         struct config_group *group,                     \
>                         const char *name)                               \
>         {                                                               \
> -       struct struct_member *gi;                                       \
> +       struct struct_member *parent;                                   \
> +       struct gadget_info *gi;                                         \
>         struct struct_in *gs;                                           \
> -       struct struct_in *new;                                          \
> +       struct struct_in *new __free(kfree) =3D kzalloc_obj(*new);       =
 \
>         int langs =3D 0;                                                 =
 \
>         int ret;                                                        \
>                                                                         \
> -       new =3D kzalloc(sizeof(*new), GFP_KERNEL);                       =
 \
>         if (!new)                                                       \
>                 return ERR_PTR(-ENOMEM);                                \
>                                                                         \
>         ret =3D check_user_usb_string(name, &new->stringtab_dev);        =
 \
>         if (ret)                                                        \
> -               goto err;                                               \
> -       config_group_init_type_name(&new->group, name,                  \
> -                       &struct_in##_langid_type);                      \
> +               return ERR_PTR(ret);                                    \
>                                                                         \
> -       gi =3D container_of(group, struct struct_member, strings_group); =
 \
> -       ret =3D -EEXIST;                                                 =
 \
> -       list_for_each_entry(gs, &gi->string_list, list) {               \
> +       parent =3D container_of(group, struct struct_member, strings_grou=
p); \
> +       gi =3D struct_member##_to_gadget_info(parent);                   =
 \
> +       guard(mutex)(&gi->lock);                                        \
> +       list_for_each_entry(gs, &parent->string_list, list) {           \
>                 if (gs->stringtab_dev.language =3D=3D new->stringtab_dev.=
language) \
> -                       goto err;                                       \
> +                       return ERR_PTR(-EEXIST);                        \
>                 langs++;                                                \
>         }                                                               \
> -       ret =3D -EOVERFLOW;                                              =
 \
>         if (langs >=3D MAX_USB_STRING_LANGS)                             =
 \
> -               goto err;                                               \
> +               return ERR_PTR(-EOVERFLOW);                             \
>                                                                         \
> -       list_add_tail(&new->list, &gi->string_list);                    \
> -       return &new->group;                                             \
> -err:                                                                   \
> -       kfree(new);                                                     \
> -       return ERR_PTR(ret);                                            \
> +       config_group_init_type_name(&new->group, name,                  \
> +                       &struct_in##_langid_type);                      \
> +       list_add_tail(&new->list, &parent->string_list);                \
> +       return &no_free_ptr(new)->group;                                \
>  }                                                                      \
>                                                                         \
>  static void struct_in##_strings_drop(                                  \
>                 struct config_group *group,                             \
>                 struct config_item *item)                               \
>  {                                                                      \
> +       struct struct_member *parent =3D container_of(group,             =
 \
> +                       struct struct_member, strings_group);           \
> +       struct gadget_info *gi =3D struct_member##_to_gadget_info(parent)=
; \
> +       struct struct_in *gs =3D to_##struct_in(item);                   =
 \
> +                                                                       \
> +       scoped_guard(mutex, &gi->lock)                                  \
> +               list_del(&gs->list);                                    \
> +                                                                       \
>         config_item_put(item);                                          \
>  }                                                                      \
>                                                                         \
>
>
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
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
-upstream-moderation/5064febc-0d82-4138-aea9-0c59daf374d6%40mail.kernel.org=
.
