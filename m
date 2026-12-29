Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798536588;
	b=ch3/yJjQzcCzmdzmyTu9qNB9XtSt/Rdpyl+2M66Urbc7nnmRzO795ljU0dXOBXuYHskD
	 3NwbnICNXGr4d2W3DXNsIXYvuIEFHDn/OV2Hukw84JfpUZaIPjjwQb0LrycVcWzCvT67K
	 Vym3dTJ5UJVjoTQTT0cppVtgR+uTOTuP4jjtHJz1aT3w98Ti/ps899glI3cHCPOO71v9V
	 lT1LdQs1STQ1h9fPC6nnMoHsSVsZUdgNyaAQRdDlqD/0m/HkNVFFsm+ZKbsx0Wtu5GQkw
	 c/REnxkTwUD5dF0aozsc2ni9TCAaxbQMr5Q2o9OTBKlg0fT6O9EMaMlwNIopypKAc5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2MRc4ODy2M/NO2XMYIXbIVkrLbQA42nQ6ker3xsXl6s=;
	b=heGeINc6K1bjHV+zVA1mvDq/kMPomRu68YF3TO+uCSVuEnLe3mUAqBrDtyeMefCqEWXh
	 aGdQBjupiuSsGZvRWWa1RAeQwGtqiKKp4lYlvukYbkbTI6Nt/CsZ4lr5DA1q1VmheAoUM
	 zcz7P7F0cHTMzA8I5FLpvPdCXVTBlC5NpDtm27om9Sijjyrbs+fCMw4j+/S+06svNmk8E
	 y+oyNC97X0DYvK3Q7nBg5+HF/CCKSlOImoXe2f7B6dZOZXPjA5mJJpGvDr1i8uyh0y4z4
	 W6Kosp8ZlJYrS4ipsWxHbirzWk/r+PmazoRk93XGDfCukoSrIVtJYrVaGq2Qx6GEt2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=noGljM9V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE1D606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 09:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=noGljM9V
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-720bbdbdbfbso3207121eaf.3
        for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 01:29:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798536587; cv=none;
        d=google.com; s=arc-20260327;
        b=PNn7j5VwUiOn5ULWtD47Yll1QFr8/4CPZ+VizZwTsHagtts79WSXqw3ryxB+YS1Eu9
         0CujLzfSKwvVRFyvuQ0oJaEmuqqYkFHzBXploPuYmDXsnqka8PUD0MH9H112cnHITAXD
         +PUjaHK1oW1ZXwZNRD4sa4xr1GSTh+yCHlzyUNO1x6FNqmu9bA99BX2UoQDC7SXQQ67G
         4SgSXhBGbhucW6MWHCBhrqH2kNU73GSV58B3+tIaWfeXOT1kVLVHA8+O0AlhKJzZcm0z
         acPEa45jR7fkT7P/fqGHeyHiVFz2x59E0L+mtdLnGQtdcHAy+Eh4mPauK81b8cxIHPUs
         rINg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2MRc4ODy2M/NO2XMYIXbIVkrLbQA42nQ6ker3xsXl6s=;
        fh=vYx2klxYRPPgH10XaxVZNkfk1iLjCwrsgECpvolJCsE=;
        b=RfRQreAb+F3TV/rdeyzsF5AJo1tshN+9lDHv6/qKdRcKwrH4fhdhjGmsBV4u9qS4ck
         S6H57xKwrj4AhaGzTd9foHEF6vLxqA+NaBBdjMhkQQH6yail53txaHIx6ZvnoMcqKbhJ
         y8gUSRidouGnB7QY6UciopgkDvhKiY6bkB2dDuOZyJzulLpfFZGkThaAOD2AyJXXuoi+
         GIuR7jcAXpk/e23cb92OVxMACrWSdcAYvRGK0OBlftQGBE+Zsy8yMnyAFEGlCuLF/zlE
         hsYFYb0eV4F2bwDWkmrCjwPCdO8VKERuHU7g/0qsIBFlMKamVrB6y3jgHi+QYrEyEFr2
         d68Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798536587; x=1799141387; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2MRc4ODy2M/NO2XMYIXbIVkrLbQA42nQ6ker3xsXl6s=;
        b=noGljM9Vskvaj8pJkBJIuTPvS6r4R7uadKY7T3zWHpvCiYOGkwd+PqB2R+59rk5VFT
         qBFn/H6YWgmu+dW+WMP+Ic/qOnF30iSCkOhHaFTFuu6RqF4AFraILttb6vBr1RB26EU5
         muG8LZB0PLuV1tjRqsXk/SRl4dHcqlSBtlrqMmDncs5NkQ18F2NWHJHzc0gvJWQzUOWq
         kMSlSzWJohTzOWXzNqil9lZd7f1Wvu1TPbmmiaNblN5BK3yfxT8cn9Z9M2MK2ILx1f2S
         YFIQ7+JvLsh/AcXT6Q/2lsPWg6l1rIpsjn4i3iuxSxZTLmDxCYW/mdUZuF6kclkKS8Vv
         nexw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798536587; x=1799141387;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2MRc4ODy2M/NO2XMYIXbIVkrLbQA42nQ6ker3xsXl6s=;
        b=DwFy1mNCwrNacMtKUHGTvrOkzhnzP2CRlc17Hw0qrlzw7l+w7Fzcgtb6GeVEf0X/Vg
         NbK31B4wT2qgQKbxj9dXBbD02Ds3AU28OtRzlBZC5efaiUXndhZ8IQp2rMYsle34KRoC
         EWxIs/KGC7y4s+nbk4UbtRmyjBWOeNNcjJXOmyRL8TatFeGG4gOkDnV6CLHfssC+7Fuh
         MVI9TjOHwvilgSdxywO8x7lXJ5CX+ZraXD5BnFp+2oaMGaOShEGGaNhvUgP9KViCUIGs
         w/Wxa4FMnnIskuBKUsObBQklVt75Vot1zJB1TWSnzXpCT4y3jtbuqVRf9PcdX7fRCbwX
         xWsw==
X-Forwarded-Encrypted: i=1; AL+hErHVrzxLGWe38LhHbZ8jlL8XtrS6mBEEGng71dk1J7PqOxoe7TYWNoL33mJ4Xaa9wTHZry7k0Pg=@lists.linux.dev
X-Gm-Message-State: AB4q+uE8uRTCaVwFkWNBbiPF16QKthcvlylyJKDQdpatyh7Ypt0/LKJX
	79gY6Q7+ssj9yJ+lTUFu+bBKOYj3g+ID30Y+D1K7rSIhUvOnoCVIiFMDThrkOWze9iHkgchleFl
	dyElWmzgJ6SaDLrTV952MG1DuCMx2Ocftdr1d372L
X-Gm-Gg: AZFdTZfb0RD4cwbb5xrS5oXOeH57372pipWeQWDCEavFmOW7BQR8rHCllDpi1MzFwCp
	OVq0KA6EBvUXiGrirZEh032jMDlIq0lF4BZcp8D1L7ZQYLfavsWlUKTjdqAMQQG2aySmlj+odgZ
	Vm6HzQAAkbm55jvZHCspXFlmJM0ZSAG8Smnz0MHWH8Y+1r0lXCCps25SqX40eh4rbNsmVcM3B24
	MvIYC071XSMVlb2kJ8YnwKR5gbcYhUfH/QKeuGhgMgKkx83OFElBuAHOaxDe04tReymja9O7n/n
	Y4ZiCL9SfT6dRRtJRU3V7xIQxXwnZ+hEqKWFPhTSBzcNcIzi3yBEonk4Gt6ipl3KppGLX4cD2Hz
	iShE3aD+QyV7LzqQ6XqKzZvI9kJXHkO1MqPWsM0RIjQhWQ/2kmU8TPzjfyOn/ng4K++1wDxeEQf
	Xhb2vHUoUJ5BmWSlltFE5zGg5TWZQCLj40Qq4IPPELx9m8ExuSNSa3NXzSjG1JZzyc5auJ+w==
X-Received: by 2002:a05:6820:c746:b0:716:e25c:4a83 with SMTP id
 006d021491bc7-73abd1395aemr14761874eaf.11.1798536586589; Tue, 29 Dec 2026
 01:29:46 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <16173f25-110d-4055-b76c-e8f00b9aef3c@mail.kernel.org>
In-Reply-To: <16173f25-110d-4055-b76c-e8f00b9aef3c@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Tue, 29 Dec 2026 10:29:35 +0100
X-Gm-Features: Aa3M54pH1n6XMQu81uvKWd2EeqDoqRA2BgFxDbTlqvfh52SJ0y1YVdPADxeHmiQ
Message-ID: <CANp29Y6z+YboYFaUu3XrW4vHs1dNm+Da7XWBy6uAGg-qYr90uw@mail.gmail.com>
Subject: Re: [PATCH RFC] md/raid1: skip no-op reshape and reject reshape
 during recovery
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold

On Mon, Dec 28, 2026 at 3:19=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> Writing to the layout or chunk_size sysfs attributes unconditionally call=
s
> mddev->pers->check_reshape(), which for RAID1 invokes raid1_reshape().
> Because raid1_reshape() does not return early when delta_disks is zero or
> reject an active recovery or resync, a no-op write (such as writing 0 whe=
n
> layout and chunk_sectors are already 0) reallocates conf->r1bio_pool and
> conf->mirrors and frees the old conf->mirrors array. Although
> raid1_reshape() calls freeze_array(conf, 0) first, get_unqueued_pending()
> subtracts conf->nr_queued[] from conf->nr_sync_pending and
> conf->nr_pending[], so sync r1bios queued on conf->retry_list via
> reschedule_retry() cancel out nr_sync_pending and allow freeze_array() to
> return immediately. Since raid1d() does not check conf->array_frozen, it
> can dequeue a sync r1bio and read conf->mirrors[i].rdev in
> sync_request_write() after raid1_reshape() has freed conf->mirrors,
> triggering a KASAN slab-use-after-free.
>
> In raid1_reshape(), return 0 when mddev->delta_disks is 0 and return -EBU=
SY
> when MD_RECOVERY_RUNNING or MD_RESYNCING_REMOTE is set in mddev->recovery=
.
> These checks prevent reallocating or freeing conf->mirrors and
> conf->r1bio_pool on no-op calls, disallow reshaping while a sync thread i=
s
> active (matching update_raid_disks()), and avoid calling md_allow_write()
> or allocating resources unnecessarily. In layout_store() and
> chunk_size_store(), only stage the new value and invoke check_reshape()
> when n differs from mddev->new_layout or (n >> 9) differs from
> mddev->new_chunk_sectors, respectively.
>
> Comparing against mddev->new_layout and mddev->new_chunk_sectors rather
> than the active layout and chunk_sectors preserves reverting a staged
> reshape parameter back to the active value on personalities that support
> staged reshapes. Placing the new guards in raid1_reshape() after checking
> chunk_sectors, layout, and level ensures invalid change requests still
> reset the new_* fields and return -EINVAL even during recovery.
>
> Fixes: 50ac168a6e0a ("md: merge reconfig and check_reshape methods.")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot
> Reported-by: syzbot+cca8e7b69dbd337f4e89@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dcca8e7b69dbd337f4e89
> Link: https://syzkaller.appspot.com/ai_job?id=3D8108b35c-6a03-4a48-96e3-e=
5220c5bdca5
> To: <linux-raid@vger.kernel.org>
> To: "Song Liu" <song@kernel.org>
> To: "Yu Kuai" <yukuai@fygo.io>
> To: "NeilBrown" <neilb@suse.de>
> Cc: "Li Nan" <magiclinan@didiglobal.com>
> Cc: "Xiao Ni" <xiao@kernel.org>
>
> ---
> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 03e35386a..b019d6153 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -4396,7 +4396,7 @@ layout_store(struct mddev *mddev, const char *buf, =
size_t len)
>                         err =3D -EBUSY;
>                 else if (!md_is_rdwr(mddev))
>                         err =3D -EROFS;
> -               else {
> +               else if (n !=3D mddev->new_layout) {
>                         mddev->new_layout =3D n;
>                         err =3D mddev->pers->check_reshape(mddev);
>                         if (err)
> @@ -4509,7 +4509,7 @@ chunk_size_store(struct mddev *mddev, const char *b=
uf, size_t len)
>                         err =3D -EBUSY;
>                 else if (!md_is_rdwr(mddev))
>                         err =3D -EROFS;
> -               else {
> +               else if ((n >> 9) !=3D mddev->new_chunk_sectors) {
>                         mddev->new_chunk_sectors =3D n >> 9;
>                         err =3D mddev->pers->check_reshape(mddev);
>                         if (err)
> diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
> index 894efb50c..71fe79ec3 100644
> --- a/drivers/md/raid1.c
> +++ b/drivers/md/raid1.c
> @@ -3313,6 +3313,13 @@ static int raid1_reshape(struct mddev *mddev)
>                 return -EINVAL;
>         }
>
> +       if (mddev->delta_disks =3D=3D 0)
> +               return 0;
> +
> +       if (test_bit(MD_RECOVERY_RUNNING, &mddev->recovery) ||
> +           test_bit(MD_RESYNCING_REMOTE, &mddev->recovery))
> +               return -EBUSY;
> +
>         if (!mddev_is_clustered(mddev))
>                 md_allow_write(mddev);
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
-upstream-moderation/16173f25-110d-4055-b76c-e8f00b9aef3c%40mail.kernel.org=
.
