Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798277680;
	b=I2QhWwx1baynIH2ABPpkhxbwWGFpdRStiymvJbg2Xyk3Y/NkVt3LPHk895qzT5BCBp0a
	 E3epgHFVsXu2O59g8d1pMJgvQKbq5eeu78Kc7M2M5NEuMJ91mV4skzrTV/oW64sX5JMho
	 earN2j7kVxsTCMOcaZyYtcTtiDpuA2hXdaBdbcuH6y8Ii7ngH5DZVQFeftHXBEui3RRIF
	 bVKSvE0QtBQkKbll/Tb4ZXey522uNgvWIbyO0y59+aObtCQXAT4wgyvh4SQJgVcjfQsG7
	 E4ft0AxGG+h1J5LwUGVcd4SGUhj9TqHirig1535CNtXVr7JsrTIRog1hZTPv56GcoDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZytCCX4hnG2xNC5ZaK26BwiUNyLk1vaRDLxHRFACmqQ=;
	b=KtGvhgWIZXO+dNw2Mu9gSJGXKJigc/NwaVBxhEPV8VgdD+p78zBUNcaeDUV8WuiqFN2A
	 V4wTwajnUT5x9gTzPojhEcxyLEKmdeZy7wJncRge8I+zw+sTJcXOETIUhJS0tCbVt/9x0
	 RSzb3DhwhdWG5XSknXXc4YIM7HqglkBfYiD+SLen6p3WTpIOBQ3fx3qEBs82NIwv04XQK
	 0lBhDQY3Sj1gSulHpqg/0pBVxX43sduG/FVen4cMsfUVLrJc9DAi1QNzH2+XwnHpcGDav
	 g4pbaK99H+RuEz3GNgZ+aGi8cj/xdlsOuYEZTTomS74lxXie8w7vxA2vq3WIJs6YwAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="aT2r2/6n";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013CA606A321
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 09:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013CA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aT2r2/6n
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-7206decfbc3so2152488eaf.2
        for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 01:34:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798277679; cv=none;
        d=google.com; s=arc-20260327;
        b=ggmW3WEta+gl8PV1tZ/za7OwBwkB5V0GbKKRyTBF99YbcOlwtwrSHlb2j1CC+QjDB0
         aJSqvGkg+s6xXR8eTLfak6ThQx7U5bvRU9oMQcwYYCZNQ6PP3RsUle6lSmvsrAByzKnD
         be4xchBszVCcRknocctDe9LNP+902rtV8FhRJIJlKUzXk5AGOBfEX8DMLpSecF8eYctI
         u849of2LAQqih+pnaxmuWe/0W6YXuhef1AFH93emh+JXZSsfLyotL3tdXpmIwtTKYLVF
         fZbwBXsiZ2F7pblssq2j9TgEM+8Lc9gqWAwHhLF5os/3M0E4pVsoc2JgEg4h3ethLGs/
         joOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZytCCX4hnG2xNC5ZaK26BwiUNyLk1vaRDLxHRFACmqQ=;
        fh=HiVpn/kHSn67N+6Oh1tFfLkWnnXSUQbP8e07U1keOws=;
        b=R6r4fbo3Ehizti0mv5fSWkb1WeD3/HeG0zYzslVA2BzLzxoAfzuOUTjjGY+7t2xjrF
         oyzf8dheJYHuX+o0BcnMg33Lua6zfw37dyEpf1H69iBJk8jILw0QtDJfUlfimnVCTEjV
         ZS/CIjmxZJc53ZhhcdUynAv4qzuh/mSlxf2ihPefFDYGPuu/iK8U0+6VSZ/+Ucdw/KA+
         3+Oyu45GMjWZTY9XIcCHo0Q04v4ftOWtoJhXNQERdjNhi92a+ysxnywW+wxIVLsNyTmA
         4tpVQ0WX4O7IFGqjuhe6VtYrBzi844lkPIHlWKUhQivZdHKUvbp2JyolyUVTmQXLgZVe
         q68Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798277679; x=1798882479; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZytCCX4hnG2xNC5ZaK26BwiUNyLk1vaRDLxHRFACmqQ=;
        b=aT2r2/6nt92E1ZU6qJLmAKiXemriUVZkGxixev9iytLYkree6iX+dk9fKlSqoSxGyC
         xUynC4DtnY6RQhNotojDsEDJDFStYMBdqaDieMe7+B2P+3AHU7yRioHftsr8PZA8oxoJ
         RRoeUqJ3WvNJBumU8DqDHIWsNnqZT7XcAnOGXs72jU6LfcxPHwoAyDx1TKwxnff5jIu4
         jSqdp4ImL9685QqWYNwSQmTl+Nl/6wV/K9n274Z7KjqZCfuf+bz50GE+hFwMZug6ELkU
         bjw76VjKoylPFWC+Wkqz6HEONVwcuhQAPmoVKDtQxHs13GX/gxKXQoRO2BqGkJ4mqy6l
         hzZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277679; x=1798882479;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZytCCX4hnG2xNC5ZaK26BwiUNyLk1vaRDLxHRFACmqQ=;
        b=idGo6GIRGDl/F6ykHGxdv5Y/2h/TYyE9O5/BfLnl13lwiGQzAuM8pXXP/Mvi3f2JNI
         brCkmKMJkw+J+uPvpw/AoPKY6Qq2WUgdZFVtwSN1ppAHdkcGZTd8JgRNsC+N2ADXgFWU
         ABI/8aTaUxBEzv1iQgNOqqifZJxph25GtOjDzSmSXS4hD+gaafU79b0yZxZYraLoCuwl
         5qJ9P+eoR1asM8AwCsNaLEdmSQU9hxBZPfpE7qIoKM3cpUe4IjlpVBBfTVFcYOzIBRpj
         QF2M85AeyUfJEhSzW2AgJI7/q32PXUsRru2lPsDS9WoObvbNC07dfGNljqfIJbel6vmj
         PByQ==
X-Forwarded-Encrypted: i=1; AL+hErHUhZJvAaHvUy+aLvbypWcm8M/vtnFz+IJ93axax1HGRiJG6D3LVnvJveVKDoKjF22xhdXYaBc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFxjksyMYwaEElsFNg0DBWJILz+mYPvaznzCXpNfkYCWQWYj6/m
	PA+VCLmXtRHlE+ZJjbPbLQrMZd+iorlNwGerr1kCvp92kWNbf/1TEkAd32OGTJ7TXOAM68HRdje
	w4n2RsXUJf/ZnfhArUnPrqvgmm+1XGekkvzawTWz/F0MqD1CXfCk54eN4
X-Gm-Gg: AZFdTZcT5Z3LnC4CUXh41eKZse9hrQwqP4gOMCUJkeYYcDfD1J7AcYQihCDVAJZU1k4
	rn7t7aGslDHzD8kh+u2RKS0Tl2hxAI7jSBabHinPR5yH7re7UnYEpuiYTkp6kPGqgaGj8kapZqy
	P0C3r55zwNi37RMHDY6ePZ+6ue2t3tGmpKqCh6kYH+TA+FC3HKmW//iBJz2RTHsmunNjLPTfh82
	HcGXYFlDGZauu5gM0frwSiZxI8P5CWe5+cAJ8MgnnDSfMATyO25xg+BX72WykK2tEN54A+2i5f4
	r6tBwI5CvF2Wyf/JXFxe7M5XGkwBsJvzNt6PX1fn1y+thL/BvmmyErGrBRLI8knyZeB1m1c21U2
	MouwIFA9h/6Jx6Thz3yas1/Qc3QCH692DwjE8iCVusrUej0LhuLCREjKB6bwEJdmX92vsxR0TZi
	4PGpjp2/gwX9TTR7cgAZkQz4t80kcs1AeP6YKmr4fahq/JiTqpKv0gy5JaMQI+LkJjNKiCS/H6Z
	18iFgjEmJbKcMSYi0vlHnMmpiNluOCB
X-Received: by 2002:a05:6820:60c:b0:71c:560e:a6fa with SMTP id
 006d021491bc7-73abcd62920mr11154955eaf.1.1798277678418; Sat, 26 Dec 2026
 01:34:38 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <d9476c82-56c5-424a-a620-ba8f72a2c313@mail.kernel.org>
In-Reply-To: <d9476c82-56c5-424a-a620-ba8f72a2c313@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Sat, 26 Dec 2026 10:34:26 +0100
X-Gm-Features: Aa3M54okOYpa3vQp9guzWS_7KHdEJF2oRwNz9SfpBL_9dtZApOkKmq1qt5T1SGU
Message-ID: <CANp29Y5c7ZrAancrScosbYCc2tbwVg1qs76FwqcqyWQO_bspuQ@mail.gmail.com>
Subject: Re: [PATCH RFC] USB: serial: ti_usb_3410_5052: zero-initialize ti_uart_config
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 1:14=E2=80=AFAM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> In ti_set_termios(), the 10-byte struct ti_uart_config buffer is allocate=
d
> with kmalloc_obj(*config), which does not zero the allocated memory. The
> cXon (byte 7) and cXoff (byte 8) fields are only initialized when
> I_IXOFF(tty) || I_IXON(tty) is true. When user space updates termios with
> both IXON and IXOFF cleared, those two bytes remain uninitialized slab
> memory, are read by dev_dbg() when enabled, and are sent to the USB devic=
e
> via ti_port_cmd_out(port, TI_SET_CONFIG, 0, config, sizeof(*config)),
> leaking two bytes of kernel heap memory over USB. This triggers BUG: KMSA=
N:
> kernel-usb-infoleak in usb_submit_urb with bytes 7-8 of 10 uninitialized.
>
> Replace kmalloc_obj(*config) with kzalloc_obj(*config) in ti_set_termios(=
)
> so the entire struct ti_uart_config buffer is zero-initialized on all pat=
hs
> before it is logged or submitted over USB.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org

Drop these from the description, they are already included below.

>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
> Reported-by: syzbot+81ea1410abbe256cb1d0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D81ea1410abbe256cb1d0
> Link: https://syzkaller.appspot.com/ai_job?id=3D54c92218-d053-4e1e-8605-d=
4a1cc817dd8
> To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
> To: "Johan Hovold" <johan@kernel.org>
> To: <linux-usb@vger.kernel.org>
> To: "Linus Torvalds" <torvalds@ppc970.osdl.org>
>
> ---
> diff --git a/drivers/usb/serial/ti_usb_3410_5052.c b/drivers/usb/serial/t=
i_usb_3410_5052.c
> index b3f00e315..89dcc0946 100644
> --- a/drivers/usb/serial/ti_usb_3410_5052.c
> +++ b/drivers/usb/serial/ti_usb_3410_5052.c
> @@ -895,7 +895,7 @@ static void ti_set_termios(struct tty_struct *tty,
>         u16 wbaudrate;
>         u16 wflags =3D 0;
>
> -       config =3D kmalloc_obj(*config);
> +       config =3D kzalloc_obj(*config);
>         if (!config)
>                 return;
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
-upstream-moderation/d9476c82-56c5-424a-a620-ba8f72a2c313%40mail.kernel.org=
.
