Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634500;
	b=K9irh/a+aa95pvPn2J++EaiExvc/UsxLKHzZHBCkCLPoyXqFaMu2Od87WM9uMXh/u5Pc
	 3Yk1flZVJdPa4w66blbcWohC+S6JCVNHjz8CK6r3ZFs69lsp9I2eINjNiOoIg41Rqa577
	 1qcyo0WGZumvFf0Yj7zcUulrEOjZUskXO66QX1OeJ0oqbIOSNESuqc/Nf9EhFr+O1gMsg
	 TwjqtvUEA81+a4J9th7iGFzL0Vxs+YEZGiiFjzcbJlEwkD3UaTemS7j0xFMFPKId0lxtd
	 imBxmiBPK9QR28jcmlihcg6ReA3GF/CcTcYs2uK+q0ykeKRlz9AjUkL+NngCnqB8xoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=roW2S8TCdP2hH42kWgV7/MG6g/3bOWNzOk/im5n6Kec=;
	b=yLi7eKxSSfB+LORz5C+MvuCyMHF85yq1swut6YRhu/6DAI8h1MNo09O6DFvNCvxzkC4+
	 wb1FchrSPBx0j6lYLSGljLvgdF9SSJAn7UIJpDvTGJIPN7NLCUJROvVnhzxXbDzj9iD5G
	 VD9hWxR0MElFWXB5L1QlpoNVktkeHeQlmdROrdKCMtkxIFL3qd3aMtqSPsx0dW7iDgGgt
	 S4QqhV+m29ydFa34jUpcph2bpk+8j8mjm13tA4sWcbwLF8E/X0yjkd8cVhZrXuBe1fIGd
	 1PtNATOglIY70ZY3cABOH9Xyk67j/4++4AOg9kdZ/06grkSKvH9sg12OSdpEeB9WolA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T0dEjU6N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50C0606A32D
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 22:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T0dEjU6N
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6df5e315bd1so2353411eaf.2
        for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 14:54:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797634499; cv=none;
        d=google.com; s=arc-20260327;
        b=STbn5Hxp+cXFJaNFr4cIgjFC7aigye7OY1uBUgoc8Bg5vnWiZnnEr2mfa9uoSP/wle
         2rN+Kg4R49mS4iXgnKSwdvQfPKjLJgzeUsdDnE44hXsoEpu5mvgDWxJQWBUerBjvX/sf
         O3eypF66pcZ9xLzfm8FtxRjBsxa1AXADtAfQ8L2PJAjhKjAIBoaohIlRAefch8Z10byD
         iDMYMqxBBHZWQrgMKS363d5M65QGi33NmLXRrKF9bN0mrdjWj2yUZLa1Eu3yfv6YHebT
         PimYMakjd6YnwdABUayG0vWycKsAfaP3i6X3EmSrOZVLo/SozfAbxQSSuqUICdvHfFNq
         cbQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=roW2S8TCdP2hH42kWgV7/MG6g/3bOWNzOk/im5n6Kec=;
        fh=XSGsk4eA/yQ6ie5OPcm60zb5/6oCM215u6E9MgkXYdU=;
        b=mmNtLHG3DBfy0WU0y1yOWEUStgDwzd0OUhplC5QWuoBUiYvc25I8VK5ADbXvd+5M+s
         696pv7JeEtTDjIrRdEQRB0uKiGIIBEN7rFrAclOc+XqGmqb5Lcej7CWxDWlx4nNxqnr4
         lFezW972PmtKoF0LZhQ0H8ebxN2yr1F7S4RD5IBDHpk3Icn7ioOYoLQpaLhN6C1gvVl3
         MHrAMTpw2xXCyXCfxkzHri3l+wfXyiDDxyB2teUZlHGWObCzZeJa9J7AVESnbUlvfeex
         1kIH82JVqRD7l3FpCe8XzsuPRfYmLdMc6YWAcSnU+9yACQv0G7R9NmjEEexmDcvKwvsD
         j1hw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797634499; x=1798239299; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=roW2S8TCdP2hH42kWgV7/MG6g/3bOWNzOk/im5n6Kec=;
        b=T0dEjU6NXek31ugGQnNTeOXUBdCUbbMGe5EAg3gJSOy3UyQ88O86b/vLr0cnetgamL
         w+1mzq3tXFTV2MA+TyZExqr1ihCO0posBw014y/a7qrbf2EC9fOGMnTQMxX5SfV7OEAg
         j9Y86OUfOblUW1PP6b1iLZUjQHE4bwYFhvk6xAXGNTNZ2xRip0sZDy48Co2UrGWx8wUH
         leWhcTCMkLMCRBzg0mkAk27v+j093oy7iofbhB7mpQXYsbELUGSHWkuFn8BYCz/iPmQ5
         4lGdUpbD3KicT9VUicbabV4/g3VDp6DanYQcAFUCTZXy6JI8EjlX9ybqoQhPOy9821dE
         VOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634499; x=1798239299;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=roW2S8TCdP2hH42kWgV7/MG6g/3bOWNzOk/im5n6Kec=;
        b=nxLbgjICMosba9fCViRJvySzn79j0K4zH8wSTyKDbumEYbbpdp/3mrv3SbIDU5XnhM
         DKfjVXiDUYnowH+f0CecJP0HNm7yIJqDFO/1JkPl9KjNfLUKp+lXYUop9CKJh7RQaXpr
         NSc2RCQwVn8+aKKg8Bp4i2UYg8kEgKhR6JVQuLJn1SUXGkE9b/bm4ayB/F9d7nVLzk+V
         nt2Yh/EIJ+TsiUgKFgBbjKreOj9NyqmDMnU+IvbZP8D5i6WABBeWUgEKt8HdlsSAjDhu
         Lr43oXwALxJ8vTdmtX4c60/8zDvvMx1t4fTd2lVo4OPQ8MQjZSp64GRXXoWLObIScN26
         HbRQ==
X-Forwarded-Encrypted: i=1; AL+hErH+7UivbXwAmhjz6Ug8FR/pnhPmtq/FVGRimhs8Wu1syXkK4lBMC4K00Iwzf5WrNs2Yb7x1H6M=@lists.linux.dev
X-Gm-Message-State: AB4q+uEnppuZtOG7sbT5tilfdR2O/l5HojPEfYS5kdkFRoLYk+AGJmKJ
	TxJ03XRChN1G2gf+2GvAQj7QmvWCglBsS6aEia2NzCxSoBxVhqNT4dnRiuJvYZw+QVYXrMIyuR9
	bqSDgP9qrzTkuT8MH8Y+G1hF5Y0Ykg4TIpEF2bYWHKiTMeJPXe/GSlNshpIs=
X-Gm-Gg: AZFdTZeGk0QVt8865g2cGJdlDlvjbb7k6Qu4wfbLU5JY1xK/V/RFUCnTXOkbRz8+8Gl
	4iUp2MMvBJkCGkrxrBOerupZeqiYw/t/ZKxRFxxy5eo0WhAuUG2+AMdOYgHop59MALiIH32oC3U
	Iv2OCRagb1EhOtzRQK3NI/BNINQ0IFrF0DZs321zdvinoTIUx6xXKGk6Bfb8tZnlFMZKPcjUsKV
	i7FifuXOMlJODmUfNkF5QMjo/EzubuiH+W/GVJUIjMrC+WIs/V272kCG2ljjvo+vjuuIjwWInXr
	Nl8i6snJe/6N1ymL/rTRo7wCjdC98nXjmKMEOBk72KLvDnMiX8bO6FxIy+42f9rwt6Gd9lzA2eX
	zuGNgFEp7jYkqcyjCn7JCn74U6tEypa4lQyOew9s2TOyIro+0ZteOkzsnskjCzYsUfyC7E7YA7B
	SPTNHDZY3b0SIwdwzQCOgHihZngRAEFhaDk/+oNhV71wdcXD8PN2gpqku0Ccv1SeIWU8l+Lyldf
	LB8S4RCnQU2+q9ZTHnO
X-Received: by 2002:a05:6820:5297:b0:720:2cb9:b659 with SMTP id
 006d021491bc7-72a21d45a88mr2350543eaf.10.1797634498257; Fri, 18 Dec 2026
 14:54:58 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <b73ae1ce-daa0-46ac-a67d-300916f56d9e@mail.kernel.org>
In-Reply-To: <b73ae1ce-daa0-46ac-a67d-300916f56d9e@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Fri, 18 Dec 2026 23:54:45 +0100
X-Gm-Features: Aa3M54pNBXfS9SaCrRUKJBiTiQ7QIYYol8A3aDyPVxIwq6mi80_sS168sABqAs0
Message-ID: <CANp29Y60h9ESTi5neBSMjK7tWHnzcgBrW96h1ky5YnYq60+FTw@mail.gmail.com>
Subject: Re: [PATCH RFC] driver core: bind pre-assigned drivers regardless of drivers_autoprobe
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold

On Fri, Dec 18, 2026 at 6:00=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> A subsystem can assign dev->driver before registering the device with
> device_add(), as usb_driver_claim_interface() does for secondary USB
> interfaces. Because the device is not yet registered, driver-core binding
> is deferred to device_add(), which calls device_initial_probe() ->
> __device_attach() to invoke device_bind_driver() and attach
> dev->p->knode_driver to the driver's device list.
>
> Previously, device_initial_probe() gated the entire __device_attach() cal=
l
> on sp->drivers_autoprobe. If drivers_autoprobe was disabled on the bus
> before device_add() ran on a device with a pre-assigned dev->driver,
> device_bind_driver() was skipped. That left a registered device with a
> non-NULL dev->driver whose knode_driver remained unattached (n_klist =3D=
=3D
> NULL). On subsequent unbind or device removal, __device_release_driver()
> sees dev->driver and calls klist_remove(&dev->p->knode_driver), causing a
> NULL pointer dereference in klist_put().
>
> Move the autoprobe check into __device_attach() by adding an autoprobe
> parameter so it only gates bus-driver scanning via bus_for_each_drv(),
> while the pre-assigned dev->driver branch still runs under device_lock(de=
v)
> to bind the driver or clear dev->driver on failure. Update device_attach(=
)
> to pass true for autoprobe, and change device_initial_probe() to check
> !sp->no_drivers and pass sp->drivers_autoprobe into __device_attach().
>
> Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding=
")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemin=
i-3.8-flash syzbot
> Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dcea0030a649d7f1f8039
> Link: https://syzkaller.appspot.com/ai_job?id=3D8dc1725b-171c-4a85-89bb-c=
31bcc7cf860
> To: "Danilo Krummrich" <dakr@kernel.org>
> To: <driver-core@lists.linux.dev>
> To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
> To: "Johan Hovold" <johan@kernel.org>
> To: "Rafael J. Wysocki" <rafael@kernel.org>
> To: "Kay Sievers" <kay.sievers@vrfy.org>
>
> ---
> diff --git a/drivers/base/dd.c b/drivers/base/dd.c
> index 521232519..a8d1d9665 100644
> --- a/drivers/base/dd.c
> +++ b/drivers/base/dd.c
> @@ -1098,7 +1098,7 @@ static void __device_attach_async_helper(void *_dev=
, async_cookie_t cookie)
>         put_device(dev);
>  }
>
> -static int __device_attach(struct device *dev, bool allow_async)
> +static int __device_attach(struct device *dev, bool allow_async, bool au=
toprobe)
>  {
>         int ret =3D 0;
>         bool async =3D false;
> @@ -1118,7 +1118,7 @@ static int __device_attach(struct device *dev, bool=
 allow_async)
>                         device_set_driver(dev, NULL);
>                         ret =3D 0;
>                 }
> -       } else {
> +       } else if (autoprobe) {
>                 struct device_attach_data data =3D {
>                         .dev =3D dev,
>                         .check_async =3D allow_async,
> @@ -1174,7 +1174,7 @@ static int __device_attach(struct device *dev, bool=
 allow_async)
>   */
>  int device_attach(struct device *dev)
>  {
> -       return __device_attach(dev, false);
> +       return __device_attach(dev, false, true);
>  }
>  EXPORT_SYMBOL_GPL(device_attach);
>
> @@ -1186,10 +1186,10 @@ void device_initial_probe(struct device *dev)
>         if (!sp)
>                 return;
>
> -       if (sp->drivers_autoprobe) {
> -               ret =3D __device_attach(dev, true);
> +       if (!sp->no_drivers) {
> +               ret =3D __device_attach(dev, true, sp->drivers_autoprobe)=
;
>                 if (ret =3D=3D 2)
> -                       __device_attach(dev, false);
> +                       __device_attach(dev, false, sp->drivers_autoprobe=
);
>         }
>
>         subsys_put(sp);
>
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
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
-upstream-moderation/b73ae1ce-daa0-46ac-a67d-300916f56d9e%40mail.kernel.org=
.
