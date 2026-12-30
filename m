Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798624389;
	b=AEUsB0SOJuIESOBLv2jtinFw1wFMLdP/zLC+KO8xeJET5eDtbDkbgrbQxWeSprV99Un4
	 wYNEwKapaw98wippsraZeRYAJpNsiBM6vhfceYCDe4zYY/cfhXaGkt1LZruQ7V1oewm//
	 LoE/qQu8qq4eQpFJpQiDlG+IAEa2dz9KZ++IXKA0wYGzmZoRJyRZIjGKlxBCk4cEtr7Xz
	 x6ut6GqE2HBG2CktPsDhaz+T+kAoKXZ4Kg5xdIdO97BvVE/jH3ozL5e/7l9uRIBMMdIzk
	 yV97DRC6dUNLfDrH5JyipdfwrNSH385IzemU/ADQDrQN3N/AqZyJsfK0RNqWRQFQ4aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uCPGiZdn49NuKDmOFWwESWcqm4zjaWlKiYVOCgmosuY=;
	b=vu7msnZsT85R/FMZrs/ixTZKnWikJi2TjQp2OjFrsTYUq3H/xxY3feD7XwAgnbFkF5EC
	 T59n1SP98dwcvaZWbW1/kFQwo37d+a3BOjJ+sy0Qq+CGBIUD3TpgUDi+Qohep7U2Zak6I
	 S/6UmbuRfzBxAbdcpy4DM/EKhWNeCbFFV/pmWMWMhded/gKIj0qKEkm9YHoyO2Kv4xAkC
	 faBc50LPYQWGU34JloYeYyEjD5AyWGGyirXap32IEcWa3NiqyfjHl8XP/0AdRa9suZ3Y8
	 z+TF9BcO5wHiOIpD86f/GpP2kVR1cKTbYtqMZekTTGcK4Unaihql9CgbTNLHgVZVgMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pvv7xxQS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C6B606A31F
	for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 09:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pvv7xxQS
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6df5e315bd1so8521317eaf.2
        for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 01:53:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798624388; cv=none;
        d=google.com; s=arc-20260327;
        b=PGkw5WDYOdOlBuNSlpZSJYXp0fHaQmJhl7o/57jbghJk2LfR46MbltR/sihNx5+MC1
         eJDVIsZQBUBN6+yjCxpV4fdvftRFkKZI5HY0WVt8L69ar/8A5ALTpJ6C7JWvdk1Q5P3i
         cBF3XNQluqgCdrnWAx8HZ+ghtu6iz6DzVe8n9x00DNRTWsZn5KY3X2A+O+aEE6tqZ+w+
         uZiE/fGBoPQdObyrc+6qZl3N5x3ueCuK6jYyjwzWljv3azrpCDoffdzljeeIfkcnVGE6
         vn9ji51cto/N/rSVWFF7SSPNGAQH2O3szcYs/w6gc1EAoGUSH25GtAAOrU7CWQVLa8M0
         GbJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uCPGiZdn49NuKDmOFWwESWcqm4zjaWlKiYVOCgmosuY=;
        fh=JfJOCx34cUA7Of/1LHqXw6PMKykdXeGGW8TQSXC9O8E=;
        b=BQR04UhFUmDK+nREC9xATTI3y5+UjHTayo21DGplL52OVGcfQPQUPu8yBS/JjBJ6FD
         cUWj0dhUOcuJDIX7161UWt3aOxzfigFH4qj7WSxz/y9h6Q57cc2DSdVBr0/sG4aH7ErJ
         xeAqWfbT+m/odepsWUV8Gx3pOC69WGVEt05Q7jso8PIQTKMXHhr5fSDLoJ369dJSAwb/
         RCdt1n1x1mr/eXGEuOU8T9wb1Qj7vl44NnT8orEJD6gW/kfkSHfnFjIKa6qvEjSC1qGZ
         sdGrN1geFB7iSHG9td9sg1ay/8qX2EyqcZPDacGQAZAcN1OJ9L6hRDLaPvONz8ZX7zAK
         qoFg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798624388; x=1799229188; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uCPGiZdn49NuKDmOFWwESWcqm4zjaWlKiYVOCgmosuY=;
        b=Pvv7xxQSvV0Hv+iiBxBLbREWPzqU7ITP8ll9bBPnQjMGDsh+bRI4lwpq+u1q03YRh0
         wTRiOYBI3JatNTpXpgvYydQzXajSwl3wHhyl2Sru6NmPIuNPFuGhT1OTkKAsPfrjOW29
         /voBnCiklBi2apBXXjfnUdk+wb0bIq7ukqczv4ejuq7BmOjTgF1crzvJDNiH67mKkHaV
         rFY87BYh2A6ko5U8CqXLAxjv/FHYq4wnfyGDhsn0BHr6fVjCKUGx4FzV3R0V54q2Wswn
         PZ0DMLcFVXjoBMVC3Gn9gDUVf1cWtrOdFFpfSME3BgsnNa2B9TJK61c4exTX5bAVhtS2
         mNhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624388; x=1799229188;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uCPGiZdn49NuKDmOFWwESWcqm4zjaWlKiYVOCgmosuY=;
        b=CGbvrQs1Kdq28guBrb7EYI0qYaM6ZobER5PSHtY9eYoB+/NxWCjXiUhaX9Re+fvpIe
         KdXAPLfehsI7nOLWlukamTc4ZpdM9mNfSkmdiM4F8dsGM+PPIfIhD9LUZjJ2qkl+3aBl
         jOhWTKohSUnRCloYyQ3nm1MCGSeD1tgg1dSh2uj/Fm1NZCg3S5aW321DQPwQU9+f5cOG
         3tlL2T1mKYYIRw3/t9nj9HCNzcS88IljxLI3kQRtdSY8dfYrnCHJ6kL8exY7jT7Zfb14
         DntHuy3qWL8dkPvxTIhrt5G7BetkgwtyLGT5vWmYqLJjDJh0mO+kipGHMO58n3pFEyxs
         5b0A==
X-Forwarded-Encrypted: i=1; AL+hErF3Sw5HYTGTN+3zeObNrAiuMczhwU2Ai9rSFxnBtCjzqSdeNIP4L8VwCnV91RRQ60+Hekjw1Ig=@lists.linux.dev
X-Gm-Message-State: AB4q+uEsJyZN0S6fTPQxhE4mM5szyky63li3FwoVSa2DQGzRtpwB0wCH
	ihrBNC+Z6QOhW0vE2ogqcxvaDfQoLy77SyZvtrTQAHrQkBUnj3VT8CA/T+77X8+FbuTVprdqQ2G
	IMAqw9uB3qJUHXtyJezOrSjnuAsiykQDQDQ39Uyfv
X-Gm-Gg: AZFdTZdXLpKcZE4/4p2HEdi+6m540SoVrUKZ/nTazwhVLjxkXEZSE2xDJfZqk9xPhTJ
	1YYHU0vsHxxO/KcyeJfmwUzC3Y/BOCO8OvQ3L8JX6AXoCserfWY5VJ56BL+OjxjmxXGc1BefyAC
	Vs02Zb6Zs70zJf1iWgLnHy8sJxQYYUse7OMwp5H4XBgT1komswB83F6TKh5VyXieOuFJ4h7akKr
	8LiXDMhgeilr2ZTC0UQ6+M8fRPuHHX0F9Fp1yci2QXNKVelTcEcgYtgW0NwcYp5zjGQIe5Y9IXB
	yKsErQQWxfq6hYiFp5L6B212Brm9ZBsrs4T2gU4+6LcnnhPxfXxy6slV/DY9qYZMk3jIg+cMtCt
	Umyb1a+CdTbW+aCs77sTtK8Mfd82HUXQuPuVGSh/Ajd47nvZpvVCw3C14BuMRkWK31kkzocFLut
	3QE3vYiO8KF9M22Vj7y8jo67f+4EPvBca5yaanguWLgRp7CPBGNSoj7PUwZ5XlP5am0dA8PjNfZ
	MQ+zFHKUJnU9lLufpQ=
X-Received: by 2002:a05:6820:a782:20b0:700:52ae:7e48 with SMTP id
 006d021491bc7-73ac667ac50mr12960314eaf.47.1798624387252; Wed, 30 Dec 2026
 01:53:07 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <ff14520d-640f-4cab-81b0-807e4ee65827@mail.kernel.org>
In-Reply-To: <ff14520d-640f-4cab-81b0-807e4ee65827@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Wed, 30 Dec 2026 10:52:54 +0100
X-Gm-Features: Aa3M54qksPy3kyuB0XXAuP42V0Fn7waQhnwXaWkley7t7Dk6kAczS-s0Zr0vC1E
Message-ID: <CANp29Y70z057be_bkVhVUbXJuOLehRR+dJgAOSUxf7wxDpscPA@mail.gmail.com>
Subject: Re: [PATCH RFC] greybus: svc watchdog: zero-initialize struct gb_svc_watchdog
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold

On Wed, Dec 30, 2026 at 6:51=E2=80=AFAM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> In gb_svc_watchdog_create(), struct gb_svc_watchdog is allocated with
> kmalloc_obj(), which does not zero-initialize the memory. Only
> pm_notifier.notifier_call is set on the embedded struct notifier_block
> before passing it to register_pm_notifier(), leaving pm_notifier.priority
> uninitialized. When notifier_chain_register() traverses the non-empty PM
> notifier list to find the insertion point, comparing n->priority against
> existing entries reads uninitialized slab memory, triggering a KMSAN
> uninit-value report and inserting the notifier at an arbitrary priority
> order.
>
> Allocate watchdog with kzalloc_obj() instead of kmalloc_obj() in
> gb_svc_watchdog_create() so that the entire struct gb_svc_watchdog,
> including pm_notifier.priority (0, the default notifier priority) and
> pm_notifier.next (NULL), is zero-initialized.
>
> The existing watchdog->enabled =3D false assignment is left unchanged to =
keep
> the fix minimal. Note that this patch relies on kzalloc_obj() with its
> default GFP_KERNEL argument; when backporting to kernels prior to the
> alloc_obj conversion, switch the corresponding kmalloc() call to kzalloc(=
)
> instead.
>
> Fixes: 192c70dcf6c6 ("greybus: svc watchdog: Disable watchdog upon enteri=
ng suspend")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
> Reported-by: syzbot+31934356515f5c9788c5@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D31934356515f5c9788c5
> Link: https://syzkaller.appspot.com/ai_job?id=3Dd208a11c-9c4a-44f6-9fac-f=
d56fa31068a
> To: "Alex Elder" <elder@kernel.org>
> To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
> To: <greybus-dev@lists.linaro.org>
> To: "Johan Hovold" <johan@kernel.org>
> To: "David Lin" <dtwlin@google.com>
>
> ---
> diff --git a/drivers/greybus/svc_watchdog.c b/drivers/greybus/svc_watchdo=
g.c
> index b318eb34b..f8cde50ee 100644
> --- a/drivers/greybus/svc_watchdog.c
> +++ b/drivers/greybus/svc_watchdog.c
> @@ -113,7 +113,7 @@ int gb_svc_watchdog_create(struct gb_svc *svc)
>         if (svc->watchdog)
>                 return 0;
>
> -       watchdog =3D kmalloc_obj(*watchdog);
> +       watchdog =3D kzalloc_obj(*watchdog);
>         if (!watchdog)
>                 return -ENOMEM;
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
-upstream-moderation/ff14520d-640f-4cab-81b0-807e4ee65827%40mail.kernel.org=
.
